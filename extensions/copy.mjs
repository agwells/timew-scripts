#!/usr/bin/env node

import * as child_process from 'node:child_process';

const stdout = child_process.execSync('timew get dom.active.tags', {encoding: 'utf8'});
const wr = stdout.toLowerCase().match(/wr\s*#?\s*(\d+)/)?.[1];
if (wr) {
    child_process.execSync('xsel -ib', {
        input: wr
    });
    console.log(`Copied "${wr}" to the clipboard`);
} else {
    console.log(`No WR in current task`);
}
