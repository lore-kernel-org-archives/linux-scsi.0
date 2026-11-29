Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944020;
	b=KCUs4xP/oS/w8Bxy1hdueBt4gI8pving7dwJOQpYMdjxIh8BQkJ9/sHAf2rM7mowe8p2
	 ockSInClFfwaXNCCnD8cJFgjVHbH92u6VvaA8xkcW3PbLGJseWqajzmmTjk8zrVvWqLG7
	 itMFWzfdWQersRJmwQoQaZgSWFrXJ2Y3+Y/WqSOAhFTeO2Nr5o6KxH8mhpbhSKOb92YqN
	 bBuNvZbJ73pTTc38NK9F+LuiMteN80IZEwizTvZSbr5WksGHnMJzYO/dVKYvmrWEk/8BE
	 RZLDK9uW/UnjkGDQ0gbG9VjlQeml1UtHz2m9cgYn313tze+BaxNzxCpFwgvVKBuaukw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944020;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=v1FQ9j7J0W5vFn+DSoLVlvKAn3ACH0S4S+CglZ2IFL8=;
	b=XDFBiJkw7+L9ZqzZ6bnXU8eEfhQrZnkC5iv4wZysdVuOgs7JUtxPYk/LIygFPqeU2xU/
	 SsXvPqI4KdLL2afIDNr6I5Pk5OdgojsXN2z/ZIdIFziKA4YK41jExlyZbx91QszZrYC2Z
	 aRtxiQNJbVLmdO8v9DALN7YFm2bvaOdqfdAdJJQdFt/N1pb/xvRY6bRB0pJOPpqdTGTsH
	 HcuUCDggugLO9oPsQ+xWQl8IayEi+lohvAbr5cjolGa8JMdpKAWuvgP1un/hF5fcXqFdq
	 Fz/YLvfiKzsI6whl2ioBPoKwT5V+l1MuYs17FhEY8BagpR+DPwfLefs077Mr8XulZlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04E0606A31C
	for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 09:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A04E0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c467e19391so12966066b6e.3
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 01:20:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944018; x=1796548818;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1FQ9j7J0W5vFn+DSoLVlvKAn3ACH0S4S+CglZ2IFL8=;
        b=jEmagC9VWZWdh6dYYifljVgewQZ7egWTL/mYPU+PFxg/KFP/QzfNIWW1CURyOrPz5s
         rNpeCSJvv0MD41SlJKaGjiPo8rJ5uLrRIOcxEVCx7LpWbH/PLkNgSbijf/SRbSjgoOdD
         Kfjf/m53n+fbgA5kSVzAA47KT2hsjA5h9IO/oMh3fB1mART/34ujqWsvFrdt+tdaqbdI
         0Fl/N+zQjMTEo4c5Tr/AbEjvY7kEsug02vrUgZVYfUpwdt8ibEmtsS0ao+IXhwCOSrM3
         u3yGhZayfIGgGP3YuhTaJEWGhptsu7I8upGc5ct8MFqQ6BVgNSRwlqa8D2RIOgOagqPb
         F7aQ==
X-Forwarded-Encrypted: i=1; AL+hErERpu/ocssTvJe9Z3W3WKTOok1a1PmeRz9sX5sxJ0+43USRztxKeHqiV57PkdLxkELOQmN02MLkh0lO@vger.kernel.org
X-Gm-Message-State: APuU4Z+WeTE1mKshUslzTH/0Xe5+d3/p3lfqbY3ejpmvYA0mIa+ZI1E/
	MUWZLMJ4BcYUv66oFPcjc3lwLz/lWVJCXtGjAd04SWt+W6YxFApLXjV2BjjuIxc8X+cGkuAxmxo
	DDdK9YdL+ezcURqNhaQqYIiQEbfs7se5PDyj4GFNA3c6uLALKYsIpoKWOJfQ=
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c168:b0:4b9:e6ab:d07b with SMTP id
 5614622812f47-57a0a40a176mr30278971b6e.27.1795944018790; Sun, 29 Nov 2026
 01:20:18 -0800 (PST)
Date: Sun, 29 Nov 2026 01:20:18 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0bee52.b0baff64.3572de.01bc.GAE@google.com>
Subject: [syzbot] [scsi?] WARNING in free_percpu
From: syzbot <syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com>
To: James.Bottomley@HansenPartnership.com, hare@suse.de, 
	linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org, 
	martin.petersen@oracle.com, ming.lei@redhat.com, mkp@kernel.org, 
	sumanesh.samanta@broadcom.com, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    8d7fe9885c62 Merge tag 'hid-for-linus-2026112301' of git:/..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=15809b09580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=1cf189394a856f11
dashboard link: https://syzkaller.appspot.com/bug?extid=4138704b4276d9a57251
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/940496b3bc81/disk-8d7fe988.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/2529ca02613a/vmlinux-8d7fe988.xz
kernel image: https://storage.googleapis.com/syzbot-assets/97cf161a9f0d/bzImage-8d7fe988.xz

The issue was bisected by AI to:

commit c548e62bcf6adc7066ff201e9ecc88e536dd8890
Author: Ming Lei <ming.lei@redhat.com>
Date:   Fri Jan 22 02:33:08 2021 +0000

    scsi: sbitmap: Move allocation hint into sbitmap

reasoning:      https://syzkaller.appspot.com/ai_job?id=9d4aee9e-face-40dc-b232-714c95f1928b

AI-generated root cause summary:
In `sbitmap_init_node()` (`lib/sbitmap.c`), if `init_alloc_hint()` succeeds in
allocating `sb->alloc_hint` via `alloc_percpu_gfp()` and the subsequent
`kvzalloc_node()` for `sb->map` fails, the error path calls
`free_percpu(sb->alloc_hint)` without resetting `sb->alloc_hint` to `NULL`. When
`scsi_alloc_sdev()` (`drivers/scsi/scsi_scan.c`) fails in
`scsi_realloc_sdev_budget_map()`, it tears down the device via
`__scsi_remove_device()`, which drops the final device reference and invokes
`scsi_device_dev_release()` -> `sbitmap_free(&sdev->budget_map)`. Because
`sdev->budget_map.alloc_hint` still holds the dangling pointer to the
already-freed per-CPU area, `sbitmap_free()` calls `free_percpu()` on it a
second time, triggering the `WARN_ON_ONCE(1)` in `free_percpu()`
(`mm/percpu.c`).

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=4138704b4276d9a57251

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: c548e62bcf6a ("scsi: sbitmap: Move allocation hint into sbitmap")

------------[ cut here ]------------
1
WARNING: mm/percpu.c:2262 at free_percpu mm/percpu.c:2262 [inline], CPU#1: syz.9.1840/15973
WARNING: mm/percpu.c:2262 at free_percpu+0x7cd/0x1510 mm/percpu.c:2239, CPU#1: syz.9.1840/15973
Modules linked in:
CPU: 1 UID: 0 PID: 15973 Comm: syz.9.1840 Tainted: G             L      syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
RIP: 0010:free_percpu mm/percpu.c:2262 [inline]
RIP: 0010:free_percpu+0x7cd/0x1510 mm/percpu.c:2239
Code: 49 29 c7 4d 01 ef 4c 39 fd 0f 82 12 fa ff ff e9 00 f9 ff ff e8 34 bf a9 ff 48 8b 34 24 48 c7 c7 40 14 1a 90 e8 34 99 90 09 90 <0f> 0b 90 e9 46 ff ff ff e8 16 bf a9 ff 48 3b 1d 1f fa 2a 0c 0f 84
RSP: 0018:ffffc9000543f548 EFLAGS: 00010286
RAX: 8000000000000001 RBX: ffff888023a82400 RCX: 0000000000000000
RDX: 0000000000000004 RSI: ffffffff8e62d962 RDI: 0000000000000001
RBP: 0000000000008c98 R08: 0000000000000001 R09: 0000000000000000
R10: 0000000000000001 R11: 0000000000000000 R12: 0000607edd7a7c98
R13: 0000000000000000 R14: ffff888023a82480 R15: 0000000000008c98
FS:  00007f0d6dfb46c0(0000) GS:ffff888122561000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000200000007000 CR3: 000000005a0c3000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 sbitmap_free include/linux/sbitmap.h:187 [inline]
 scsi_device_dev_release+0x5fc/0x12b0 drivers/scsi/scsi_sysfs.c:482
 device_release+0xd2/0x270 drivers/base/core.c:2640
 kobject_cleanup lib/kobject.c:689 [inline]
 kobject_release lib/kobject.c:720 [inline]
 kref_put include/linux/kref.h:65 [inline]
 kobject_put+0x1f7/0x640 lib/kobject.c:737
 put_device+0x1f/0x30 drivers/base/core.c:3886
 __scsi_remove_device+0x2a3/0x430 drivers/scsi/scsi_sysfs.c:1527
 scsi_alloc_sdev+0xc2a/0xe90 drivers/scsi/scsi_scan.c:384
 scsi_probe_and_add_lun+0x555/0xd30 drivers/scsi/scsi_scan.c:1227
 __scsi_scan_target+0x1a3/0x4b0 drivers/scsi/scsi_scan.c:1803
 scsi_scan_channel+0x1b6/0x1e0 drivers/scsi/scsi_scan.c:1897
 scsi_scan_host_selected+0x307/0x3f0 drivers/scsi/scsi_scan.c:1922
 scsi_scan drivers/scsi/scsi_sysfs.c:151 [inline]
 store_scan+0x435/0x480 drivers/scsi/scsi_sysfs.c:191
 dev_attr_store+0x58/0x80 drivers/base/core.c:2509
 sysfs_kf_write+0xf2/0x150 fs/sysfs/file.c:145
 kernfs_fop_write_iter+0x3e0/0x5f0 fs/kernfs/file.c:345
 new_sync_write fs/read_write.c:575 [inline]
 vfs_write+0x6af/0x1040 fs/read_write.c:667
 ksys_write+0x12a/0x250 fs/read_write.c:719
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f0d6d1a9a19
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f0d6dfb4028 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007f0d6d435fa0 RCX: 00007f0d6d1a9a19
RDX: 0000000000000005 RSI: 00002000000004c0 RDI: 0000000000000007
RBP: 00007f0d6d239156 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f0d6d436038 R14: 00007f0d6d435fa0 R15: 00007ffd731f8988
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
