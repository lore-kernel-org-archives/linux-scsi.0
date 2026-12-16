Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437152;
	b=B/wOeHO3BockXh+F9Pm03X/EwfMc4ipWRINkFrT/ZWn/AUqq+7RDBfmuOnDpg4R7HxeV
	 rdFAM1shFJQFgY4mYQJKje9Ijj91AFCychuEOYLTxcMAtwecXRyyxb7BtOadva99h2g6f
	 6EDyS7v4c4tG1sr1MrxYjbwxmHvmndNdKHTwCJcUUSn8tEBn+ChL3wm2Co5ns5OZ08ftC
	 BL3u0PWNUI7rp8/Irq4KmD3T8RJOq6mZXis1IZB6z8tdB5eBfnWT6PzEVo+Hwg6wmhzL7
	 GZlDyJwQOAnf3ScLydafY4POnhmpTs5cRjbRVET0o1L9LlszSgwi1RbufJSyvTlLs2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tqO2e5bj/vWrwhTTOUqeUG84pcapNGSWXdGQUABNCUQ=;
	b=KzV3j5oTN+WTvAMhSYMQeqDAgUvJwsuj8X3bnfJNgDgHTBHkQ5+MGUine2guk0r/bKty
	 RJTLB1NDwrR4XPcrKhsrk0Q6D3C+32qEysYuqV+rYnF7mZbVZz8n+Q/lpQsIoXhszCF9N
	 l3jxbPgTIrVvecuNQnKITbpdqh6S3f7Udp1q/An2QfgzgvH/oMGYGGijzbFt6gyzXjCzv
	 Bcggrefhyf/dP2LEMcEQm3+9MMvDmf8FgJWZe9s8ovnr/wFOw7SBw9oxu5BZAkzxxLPjZ
	 GQD4N02eD7KoOxbEBectqULvvnSmhY9ccSKk/ZrlxtbINDhIfOakJdEoBFnMUtn8WzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfnydbRn;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF732606A683
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 16:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF732606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfnydbRn
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5cd9b3131so107432c88.1
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 08:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437151; x=1798041951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tqO2e5bj/vWrwhTTOUqeUG84pcapNGSWXdGQUABNCUQ=;
        b=CfnydbRnHT20fDLViY86XwAdr8F/JKgdrGjmLLhZXI5zr++xV4W980UrVyxJYhnYlg
         NTtzyE9lv8D2mJx+OHd7Q2cyLnP+ip1sLDfDwLg4buIPtyLOpYKxjGp9kFQCaWUFMuMh
         LFzOsFKJXZJP7ykclaEkTAeg7V32FZctte0pwTUsf8S3qbAp05qEJzYWiHIrp5mXS7cW
         wYS5Hzp52RlI0RzPIQ01RflQUoFF7mVGDjbjksOpDHbzSj46rnRyINm9k+in1vjl32Cg
         cEqFKvRsXnhW+sWhzEsZmYCJy//EAlrIFOIG0HO1h84H2yHiyoJBx6vGyiOsvmWx9jZt
         Nw3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437151; x=1798041951;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tqO2e5bj/vWrwhTTOUqeUG84pcapNGSWXdGQUABNCUQ=;
        b=fzab2kV4WCCZHyBbWlo9Ifp5EMhzuCnK0HOnfyVo/om3RbkXJCEATZLCSzcjzJmJJD
         ue9l8YbI7DYdysWYy1goHaIr1Ky74isV6/ob05nEFcPDM3hSvw9MR2rY8cREZnnAKplS
         M7C2q9Tq+0ll4PALZWjRo/6vO6bNN13gKEZ7eRNXpPDqYMNF+UzeY4D3MW1UvmzIPU2U
         ne1ZfcI6X6Nw2NJKm3FzU2nWvILJL8zLob9eIR5y+8UsBliDjylWbUQgrpor5XiNYI43
         W0pKFRL9MUueFJQFTeRfjasqueHRymOLFdQXNMAw4z/3gMFvs9nm/lLUa3vq2HvsBcYl
         CSoQ==
X-Forwarded-Encrypted: i=1; AL+hErGCdQ4IkNgMUA5FI76T3Lhf8/co8j7gr/EqqSVaHwwYyCsaxUzA8MkRAQ+q8Pjnfg8qhpXs0gySVadl@vger.kernel.org
X-Gm-Message-State: AB4q+uFjn+//zldXgjcod52MykV8AXGrpk+yA6H7hwvg5bc6PwRXgxex
	YsVz8lQQhL7nwQGHd1kFn81xf7y0dTiej17aiF8u58WNnn7jM+179Y9O
X-Gm-Gg: AZFdTZed+6o6YEIlI1kKDAxKSioVgXzJjfQfB7dSgnNVpfkNmL6cY2VdgEQRV5gBvpr
	CUqcBduB6eth44VpoMzrdeg9YQbymYz9SLr3i7r5HM2+VEZHUEA9NfV/B8U/ngIkSbssjMDBMnM
	c+W2qiWpfzh9AjD7WB65q1AVgqhxQJQjEKF9i2QZBOJ7JoKZe44hIDkJaizArxRoEBcrzTZsJxQ
	xKskJ8mpRLs01+Vke7ves9L3GII7X7/R+heBKd52PZNYn53/EurlxH3EdQbGj6YdoqCWagnIAJJ
	F5C8QUaoEVXM4zKrsLtEuUiPuiHngeRlk1jRW3mFtwSUxgaED/TVk2dUbbPLtdEPnaEkfdMU8vn
	QJPfFfwPVd40lh+EB1eofmYOZb7r3xuuCzDqaTsUDvEOx073kwcWn1SOCPkdL5Hgcalwas+EpDf
	ipGJ1M+FulvPktaOISd4vrf1fEMSXhwVyJbE63SRwhS5BwbT1K1tOjAXW2YY+MgZesY4E3cJKxP
	8N6mHkzMfQvoNhtqLJANln9bBQuph348jm/34abb+3blZgXJ2ZkMVkD1AmX816bISGdVEr8vLsE
	NofF4jilbsrhvYbLNQFKsaxXYhdNOrYfOxmQokDq8SLlNPqfc6iov2xoKvCLlpZr0KUGnlYr74R
	Tpm/ev6r0o2hS9FfTT41ACT5zfq398PK2DkE=
X-Received: by 2002:a05:7022:b18d:20b0:1b6:161f:b010 with SMTP id a92af1059eb24-1bad169a10emr385444c88.12.1797437150613;
        Wed, 16 Dec 2026 08:05:50 -0800 (PST)
Received: from localhost.localdomain (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm11572203c88.2.2026.12.16.08.05.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 08:05:50 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	jasowangio@gmail.com,
	michael.christie@oracle.com,
	mkp@kernel.org
Cc: pbonzini@redhat.com,
	stefanha@redhat.com,
	eperezma@redhat.com,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>
Subject: [PATCH v2 0/2] vhost-scsi, target: validate T10 PI scatterlists supplied by the guest
Date: Wed, 16 Dec 2026 13:05:31 -0300
Message-ID: <20261216160533.26497-1-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With VIRTIO_SCSI_F_T10_PI negotiated, a vhost-scsi guest hands over a PI
buffer with each command, and vhost-scsi maps it into the protection
scatterlist without looking at its layout. The DIF code in the target
core walks that list in tuples of 8 bytes and assumes each entry holds
whole tuples, and the block layer integrity code does not expect a PI
payload that ends in the middle of a tuple.

So a guest can send a PI segment that splits a tuple, through its size
or by crossing a page boundary, and make the host kernel access memory
past the end of a scatterlist entry. What happens depends on the LUN
setup:

 1. An out-of-bounds write in sbc_dif_generate(), for a READ with
    fabric_prot_type set or a WRITE to a LUN with PI.
 2. An out-of-bounds read in sbc_dif_verify().
 3. With an iblock LUN on a disk formatted with PI, where LIO turns PI
    on by itself, a KASAN slab-out-of-bounds read in
    blk_integrity_copy_to_tuple() followed by an endless loop in a
    target_submission kworker on 7.3 and later. On 6.12 and 6.18 it is a
    conditional write past the PI buffer from
    t10_pi_type1_prepare()/_complete() instead.

Patch 1 rejects PI segments that split a tuple in vhost-scsi, where the
untrusted buffer comes in, and fails those commands with
VIRTIO_SCSI_S_BAD_TARGET. That alone stops every malformed request in
the tests below. Patch 2 adds a similar check in target_submit_prep()
for any fabric that passes a protection scatterlist: every entry must
hold whole tuples, and the list must not be shorter than
cmd->prot_length. It is the counterpart, for the protection scatterlist,
of Jia Jia's "scsi: target: reject undersized passthrough data
scatterlists" and does not depend on it.

Affected versions:

The PI mapping goes back to v3.16 (95e7c4341b8e), the READ path to v4.1.
Reproduced under QEMU/KVM on v6.6, v6.12, v6.18, v7.3, 6.12.122,
6.18.68, 7.3.9, v7.4-rc7 and next-20261215.

WRITE with WRPROTECT=0 to a LUN with PI only became affected with
1f5bc40e33d ("vhost-scsi: do not count PI bytes in the data length"),
which is in 7.4-rc2 and in the stable releases above. Before that, such
commands failed the transfer length check, and reverting it on 7.4-rc7
brings that failure back while READ stays affected. WRITE with WRPROTECT
set goes through sbc_dif_verify() and is affected either way.

The code is unchanged in mainline as of d74658b96e25 and in
next-20261215, and the series applies cleanly to d74658b96e25.

Exposure is limited to hosts running vhost-scsi with T10 PI offered to
the guest. QEMU's vhost-scsi "t10_pi" property is off by default.

Backporting:

Patch 2 applies cleanly to 6.12.y, 6.18.y and 7.3.y. Patch 1 uses an
error label that is called revert_iter_get_pages before 7.4. On 6.18.y
and 7.3.y that rename is the only change needed. On 6.12.y the context
differs too. See the note in patch 1.

Testing:

x86_64 under QEMU/KVM, no network, 7.4-rc7 with KASAN and UBSAN. Lockdep
was enabled too, but a lockdep warning that predates this series fires
at VHOST_SCSI_SET_ENDPOINT and turns it off before the test starts, so
it did not cover the test itself. The reproducer is a small userspace
vhost-scsi frontend: it opens /dev/vhost-scsi, negotiates T10 PI and
sends READ(10)/WRITE(10) with malformed and valid PI. A configfs script
sets up the fileio and iblock backends (scsi_debug dif=1 dix=1 for the
latter).

Without the series the out-of-bounds write hits 1000 times out of 1000,
and the test fails 4 of 13 cases on the fabric setup, 1 of 5 on fileio
with PI, and 1 of 6 on iblock, the last one with KASAN and an RCU stall.
With v2, all 24 cases pass, with no KASAN report and no stall. Malformed
PI is rejected without touching memory outside the PI buffer, and every
malformed command now gets a response. Valid PI still works: 1 and 4
blocks, a buffer crossing a page boundary at an aligned offset, PI at
offsets 4 and 59 within a page, PI split over two descriptors, WRPROTECT
checks with a good and a bad guard tag, and reading stored PI back. v1
failed the four cases with PI at unaligned offsets.

Patch 1 alone and patch 2 alone each pass all 24 cases as well. With
patch 2 alone, malformed requests fail with CHECK CONDITION.

The bare metal run described in v1 was done with v1: an x86_64 box with
a distribution 7.3.8 build, where stock and rebuilt unpatched modules
showed the bug on fabric and on fileio with PI, and the patched modules
passed. v2 was tested under QEMU only.

Not tested: architectures other than x86_64, a real guest driver with
QEMU t10_pi=on (the frontend stands in for it), and real PI hardware.

The reproducer went to the maintainers privately with v1.

Changes in v2:

Patch 1 now checks only the length of each PI entry and no longer its
offset, so layouts allowed by VIRTIO_F_ANY_LAYOUT that keep every tuple
whole are not rejected. It also returns -EIO instead of -EINVAL, so the
guest gets a response instead of a descriptor that is never completed.
Both points came from Sashiko's review of v1. The subject changed to
match, since the check is no longer about alignment. Patch 2 is
unchanged. The tests gained valid PI at unaligned offsets, and the
testing notes now say that lockdep did not cover the test, which v1 did
not make clear.

v1: https://lore.kernel.org/r/20261216061103.2950294-1-paulnejaoff@gmail.com

Tool disclosure:

This work was assisted by an LLM. I reviewed the series and the test
results, reproduced the problem under QEMU/KVM and ran the test on bare
metal myself, and take responsibility for the changes.

Paulneja (2):
  vhost-scsi: reject T10 PI segments that split a tuple
  scsi: target: reject malformed passthrough protection scatterlists

 drivers/target/target_core_transport.c | 33 ++++++++++++++++++++++++++
 drivers/vhost/scsi.c                   | 13 +++++++++-
 2 files changed, 45 insertions(+), 1 deletion(-)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
