vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    if ev.data.spec.name == 'differ.nvim' and (ev.data.kind == 'install' or ev.data.kind == 'update') then
      vim.system({ 'make', 'go-build' }, { cwd = ev.data.path }):wait()
    end
  end,
})

vim.pack.add { 'https://github.com/fostertheweb/differ.nvim' }

require('differ').setup { merge = { layout = 'inline' } }

vim.keymap.set('n', '<leader>r', function()
  require('differ.pr.repo').resolve(nil, function(err, coords)
    if err then
      vim.notify(err.message, vim.log.levels.WARN, { title = 'Needs your review' })
      return
    end

    Snacks.gh.pr {
      title = 'Review',
      repo = coords.owner .. '/' .. coords.repo,
      search = 'is:pr user-review-requested:@me state:open archived:false sort:updated-desc',
      limit = 1000,
      live = false,
      matcher = { frecency = false },
      actions = {
        differ_pr = {
          desc = 'Open pull request in Differ',
          action = function(picker, item)
            if not item then
              return
            end
            picker:close()
            vim.schedule(function()
              vim.cmd(('Differ pr view %d'):format(item.number))
            end)
          end,
        },
      },
      win = {
        input = {
          keys = {
            ['<CR>'] = { 'differ_pr', mode = { 'n', 'i' } },
            ['<M-a>'] = { 'confirm', mode = { 'n', 'i' } },
          },
        },
        list = {
          keys = {
            ['<CR>'] = 'differ_pr',
            ['<M-a>'] = 'confirm',
          },
        },
      },
    }
  end)
end, { desc = 'Requested PR reviews' })
