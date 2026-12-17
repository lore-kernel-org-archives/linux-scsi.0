Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551466;
	b=GV6fgCuLdupzPtDHMYudv2OHXPco/+Yc1J0HOsgRLM8n10riTb4QBB56HmmtEOAe4EvD
	 1vlDxCdWiG88tQx+OuIUdchpMpGrr1klxhdM8aJpG2866GLMNY53Rccx5FMY0/7Y63ldZ
	 R1uPvydihEKT8hgZJYdo/isjoeV6VwhANyb8aP+UJp34aSCiyfCN4ruXgcOLfZA+QbkCa
	 jHvinOfnlWYJiyOas+Bmj0j1RsArBsNZhbXB7K1sfxxu50/u9oBJr8FWaLXlmfmwoHH3Z
	 u8PsDLdQf7TvYKQt/RwAfihHLoPmAut3r7sM+8gfwMXq7G/qKZ5Y47pbZVGN/a9rCGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551466;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VCfcLDKEzcWipTwMkLa52aVeSzzxnBMqk8S5DuFbBaY=;
	b=Zq/joOB+OCE+/SMegZpIVISf8fvD/hXW+4MERmLxuKKQL4g4Xi+GdZG8009cyl4/ovgt
	 PRtu3UnnDKKLXk6E7vIpO+CyMWUBGP6NNeh1Xrs+58kfu0/VbUA9CHs9k5dNwxOkh16j+
	 VBRq9tMifRvXBy9dUbfnJoNBGfO0Fsfg3pNGTZO+5IrxcESnfKce+049lQ40cnJoWl13q
	 0ZnuPOfO44HGGH9arsi4fa2eekbBWylPvJS8ZNwjHW25RxQrL7wrQaNfrvZMZocF9aYPQ
	 CKPpuEnOl8ATM8WntUTP7jwTlPK25BA6N5ZRe7L/vRw13iaOIlJcmytobzcUZ4Zcp6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PVTtLhmi;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BDE606A69C;
	Thu, 17 Dec 2026 23:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95BDE606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PVTtLhmi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=VCfcLDKEzcWipTwMkLa52aVeSzzxnBMqk8S5DuFbBaY=; b=PVTtLhmi6J8M8m0/Om0X6KLZwv
	2bG+3jt0NV9RzAyWB4rxCUKuQkoYaiovE2Z5DmbIqLoM02OqOFvhgkc0N+ULJhsDF/QPhEd31gADV
	tIdHFilgN24KfvfUbGbnqDC4JNCqZoQoAT3I2zVQJWNm4AHGoWyEBTEw+IO9ne9GUKr4KqMzbpN4v
	TGyWwfUg+/q2+n5GzwDDV4u3FIkO6LR0j8plcQ+v1Zia4ZFu9TvUEOd1j9ygRwHb0QoSS9WDu4goU
	hUakenTi0fQ3kbc8Dtnt8EwkV1kvBzM9D7bCmApFKSW1zy2QW1Ebc+LWM/rMHy0YLZNUBIlGJeBzY
	xIBtLx+g==;
Received: from [50.53.43.113] (helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeLFZ-00000000mSO-0L7c;
	Thu, 17 Dec 2026 23:51:05 +0000
From: Randy Dunlap <rdunlap@infradead.org>
To: linux-kernel@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Doug Gilbert <dgilbert@interlog.com>,
	linux-scsi@vger.kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>
Subject: [PATCH v2 4/4] block: move block IO controls from fs.h to blkpg.h
Date: Thu, 17 Dec 2026 15:51:00 -0800
Message-ID: <20261217235100.1583480-5-rdunlap@infradead.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217235100.1583480-1-rdunlap@infradead.org>
References: <20261217235100.1583480-1-rdunlap@infradead.org>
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

David wrote in 2012 in fs.h
(607ca46e97a1 ("UAPI: (Scripted) Disintegrate include/linux")):
  probably all these _IO(0x12,*) ioctls should be moved to blkpg.h.

Move the block IO controls from fs.h to a more appropriate place
in blkpg.h.

After this move, I did multiple cross-ARCH builds and found 3 drivers
that need to include blkpg.h. They are patched separately (prior to
this patch).

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
---
v2: address sashiko comments:
  - include <linux/types.h> in bpkpg.h for __u64
  - include <linux/blkpg.h> in fs.h when ifndef __KERNEL__
    to prevent userspace breakage

Cc: Jens Axboe <axboe@kernel.dk>
Cc: David Howells <dhowells@redhat.com>
Cc: linux-block@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org
Cc: Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>

 Documentation/userspace-api/ioctl/ioctl-number.rst |    3 
 include/uapi/linux/blkpg.h                         |   43 +++++++++
 include/uapi/linux/fs.h                            |   49 -----------
 3 files changed, 45 insertions(+), 50 deletions(-)

--- linux-next-20261209.orig/include/uapi/linux/blkpg.h
+++ linux-next-20261209/include/uapi/linux/blkpg.h
@@ -4,9 +4,52 @@
 
 #include <linux/compiler.h>
 #include <linux/ioctl.h>
+#include <linux/types.h>
 
+#define BLKROSET   _IO(0x12,93)	/* set device read-only (0 = read-write) */
+#define BLKROGET   _IO(0x12,94)	/* get read-only status (0 = read_write) */
+#define BLKRRPART  _IO(0x12,95)	/* re-read partition table */
+#define BLKGETSIZE _IO(0x12,96)	/* return device size /512 (long *arg) */
+#define BLKFLSBUF  _IO(0x12,97)	/* flush buffer cache */
+#define BLKRASET   _IO(0x12,98)	/* set read ahead for block device */
+#define BLKRAGET   _IO(0x12,99)	/* get current read ahead setting */
+#define BLKFRASET  _IO(0x12,100)/* set filesystem (mm/filemap.c) read-ahead */
+#define BLKFRAGET  _IO(0x12,101)/* get filesystem (mm/filemap.c) read-ahead */
+#define BLKSECTSET _IO(0x12,102)/* set max sectors per request (ll_rw_blk.c) */
+#define BLKSECTGET _IO(0x12,103)/* get max sectors per request (ll_rw_blk.c) */
+#define BLKSSZGET  _IO(0x12,104)/* get block device sector size */
 #define BLKPG      _IO(0x12,105)
 
+#if 0
+/* Some people are morons.  Do not use sizeof! */
+
+#define BLKELVGET  _IOR(0x12,106,size_t)/* elevator get */
+#define BLKELVSET  _IOW(0x12,107,size_t)/* elevator set */
+/* This was here just to show that the number is taken. */
+#endif
+/* A jump here: 108-111 have been used for various private purposes. */
+#define BLKBSZGET  _IOR(0x12,112,size_t)
+#define BLKBSZSET  _IOW(0x12,113,size_t)
+#define BLKGETSIZE64 _IOR(0x12,114,size_t)	/* return device size in bytes (u64 *arg) */
+#define BLKTRACESETUP _IOWR(0x12,115,struct blk_user_trace_setup)
+#define BLKTRACESTART _IO(0x12,116)
+#define BLKTRACESTOP _IO(0x12,117)
+#define BLKTRACETEARDOWN _IO(0x12,118)
+#define BLKDISCARD _IO(0x12,119)
+#define BLKIOMIN _IO(0x12,120)
+#define BLKIOOPT _IO(0x12,121)
+#define BLKALIGNOFF _IO(0x12,122)
+#define BLKPBSZGET _IO(0x12,123)
+#define BLKDISCARDZEROES _IO(0x12,124)
+#define BLKSECDISCARD _IO(0x12,125)
+#define BLKROTATIONAL _IO(0x12,126)
+#define BLKZEROOUT _IO(0x12,127)
+#define BLKGETDISKSEQ _IOR(0x12,128,__u64)
+/* 130-136 and 142 are used by zoned block device ioctls (uapi/linux/blkzoned.h) */
+/* 137-141 are used by blk-crypto ioctls (uapi/linux/blk-crypto.h) */
+#define BLKTRACESETUP2 _IOWR(0x12, 142, struct blk_user_trace_setup2)
+/* 143-145 are used by storage element management for zoned block devices. */
+
 /* The argument structure */
 struct blkpg_ioctl_arg {
         int op;
--- linux-next-20261209.orig/include/uapi/linux/fs.h
+++ linux-next-20261209/include/uapi/linux/fs.h
@@ -14,6 +14,7 @@
 #include <linux/ioctl.h>
 #include <linux/types.h>
 #ifndef __KERNEL__
+#include <linux/blkpg.h>
 #include <linux/fscrypt.h>
 #endif
 
@@ -272,54 +273,6 @@ struct file_attr {
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
-/* the read-only stuff doesn't really belong here, but any other place is
-   probably as bad and I don't want to create yet another include file. */
-
-#define BLKROSET   _IO(0x12,93)	/* set device read-only (0 = read-write) */
-#define BLKROGET   _IO(0x12,94)	/* get read-only status (0 = read_write) */
-#define BLKRRPART  _IO(0x12,95)	/* re-read partition table */
-#define BLKGETSIZE _IO(0x12,96)	/* return device size /512 (long *arg) */
-#define BLKFLSBUF  _IO(0x12,97)	/* flush buffer cache */
-#define BLKRASET   _IO(0x12,98)	/* set read ahead for block device */
-#define BLKRAGET   _IO(0x12,99)	/* get current read ahead setting */
-#define BLKFRASET  _IO(0x12,100)/* set filesystem (mm/filemap.c) read-ahead */
-#define BLKFRAGET  _IO(0x12,101)/* get filesystem (mm/filemap.c) read-ahead */
-#define BLKSECTSET _IO(0x12,102)/* set max sectors per request (ll_rw_blk.c) */
-#define BLKSECTGET _IO(0x12,103)/* get max sectors per request (ll_rw_blk.c) */
-#define BLKSSZGET  _IO(0x12,104)/* get block device sector size */
-#if 0
-#define BLKPG      _IO(0x12,105)/* See blkpg.h */
-
-/* Some people are morons.  Do not use sizeof! */
-
-#define BLKELVGET  _IOR(0x12,106,size_t)/* elevator get */
-#define BLKELVSET  _IOW(0x12,107,size_t)/* elevator set */
-/* This was here just to show that the number is taken -
-   probably all these _IO(0x12,*) ioctls should be moved to blkpg.h. */
-#endif
-/* A jump here: 108-111 have been used for various private purposes. */
-#define BLKBSZGET  _IOR(0x12,112,size_t)
-#define BLKBSZSET  _IOW(0x12,113,size_t)
-#define BLKGETSIZE64 _IOR(0x12,114,size_t)	/* return device size in bytes (u64 *arg) */
-#define BLKTRACESETUP _IOWR(0x12,115,struct blk_user_trace_setup)
-#define BLKTRACESTART _IO(0x12,116)
-#define BLKTRACESTOP _IO(0x12,117)
-#define BLKTRACETEARDOWN _IO(0x12,118)
-#define BLKDISCARD _IO(0x12,119)
-#define BLKIOMIN _IO(0x12,120)
-#define BLKIOOPT _IO(0x12,121)
-#define BLKALIGNOFF _IO(0x12,122)
-#define BLKPBSZGET _IO(0x12,123)
-#define BLKDISCARDZEROES _IO(0x12,124)
-#define BLKSECDISCARD _IO(0x12,125)
-#define BLKROTATIONAL _IO(0x12,126)
-#define BLKZEROOUT _IO(0x12,127)
-#define BLKGETDISKSEQ _IOR(0x12,128,__u64)
-/* 130-136 and 142 are used by zoned block device ioctls (uapi/linux/blkzoned.h) */
-/* 137-141 are used by blk-crypto ioctls (uapi/linux/blk-crypto.h) */
-#define BLKTRACESETUP2 _IOWR(0x12, 142, struct blk_user_trace_setup2)
-/* 143-145 are used by storage element management for zoned block devices. */
-
 #define BMAP_IOCTL 1		/* obsolete - kept for compatibility */
 #define FIBMAP	   _IO(0x00,1)	/* bmap access */
 #define FIGETBSZ   _IO(0x00,2)	/* get the block size used for bmap */
--- linux-next-20261209.orig/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ linux-next-20261209/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -87,8 +87,7 @@ Code  Seq#    Include File
 0x10  00-0F  drivers/char/s390/vmcp.h
 0x10  10-1F  arch/s390/include/uapi/sclp_ctl.h
 0x10  20-2F  arch/s390/include/uapi/asm/hypfs.h
-0x12  all    linux/fs.h                                                BLK* ioctls
-             linux/blkpg.h
+0x12  all    linux/blkpg.h                                             BLK* ioctls
              linux/blkzoned.h
              linux/blk-crypto.h
              linux/blkdev.h
