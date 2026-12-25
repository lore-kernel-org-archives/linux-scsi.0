Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166085;
	b=IsqUyw3SnUYmFgnjgvrLHhf294zrC/493f/GRT58YdPJHKXfeHhdC2Ik4L7yQ84OFvn/
	 LN8zry6DM3923d/pEi0U8/ziNUS2sj7XtbS17r05BW8JdGmxlEZE0dk0MCjDF5VOpxOqo
	 Ee7AoRcU2p/pGZ2mio5t8FaiEiT9ODfC2DLQRgm/ULeKJipt4QwNTzqwAp/qEz3wpoMS7
	 SKXdSxAddp8r5Au8TZVq8sT0sZzJk2GWKUD/vjBpfChf4NCTLNgnYKCW5APUC/z+zTILc
	 1+mkOUPmKjcmGLQdCg9ciy+JN9u8+ewqUpfGiNVkbUfQ5BtHgdsGx1DVJZcldNCUYiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166085;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4O+x8fUfy0EJAUGcPS4U5qU5qrBM6/EEnAQIaiNx5qc=;
	b=QkSSlckMkKakFQtl0S9mVdcovE/iUnYA26qtExEw5F71pf63hfY+y5+8le7b+OoaCu6I
	 tz21VyWPEzn2zV9SHl3YsszmqUwTkaXR/94jwRdQR5IgB4DGDANJUpRptcU0m+BzezoAc
	 xxRUhSwk3FSk7GGNGVz0dDOIizV1Rvftsr7zyT+4sqY8oCq7ynpYXYtfBoyJFOR+TzsXx
	 qSDqtb47wypSL65YoHjSXuZtJ55+d3wMNzV0iwSCW+8Ria2Y8v0E9eK20l1vvqw3YtRNe
	 9Njzo8MQdH8H1+M9G13/g7TzY+k4FzTiW3/sFYkqPUHABNRth42cwD7Zh5+wiObViSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=ui9n3HFJ;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687A5606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 02:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 687A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=ui9n3HFJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798166081; x=1798425281;
	bh=4O+x8fUfy0EJAUGcPS4U5qU5qrBM6/EEnAQIaiNx5qc=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ui9n3HFJ7PSh+vpe9m37RuB6UmfST1sk3AkNBs06rWe0Q+ncBQfVyLY3XtIr+JoQ2
	 yVBk9L8b+Pjx5E+qIoUTMvTFieMKodNQJszhEqHgDH2VFaDbWIYJfX65NJYKAGqrUj
	 6+z7vRWTYcJvPsIqLGR5R9ntGmw5TGCbrAku58OZaig3mLW3iBDcsdti1WyPsQsKYg
	 zLwNtyVbJhFi2FVsEhk096iVhoMA1xgLuMn/czpQOAWUD5vlu0f4/jQokp8v/XfIux
	 q6LGiL5olO6ZORaG5T960yeOhKWuuez/SwJXxZ+QrZRBIJY0EJ7Q6BBDa4Z3I3FRUH
	 EZy5gGBAVC4VA==
X-Pm-Submission-Id: 4jwVDt2zKgz1DDKk
From: Miroslav Cimerman <mc@raidlab.org>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Andrei Vagin <avagin@google.com>,
	Mike Christie <michael.christie@oracle.com>,
	Stuart Hayes <stuart.w.hayes@gmail.com>,
	"Bryant G. Ly" <bryantly@linux.vnet.ibm.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: target: file: Honor O_DSYNC with fd_async_io=1
Date: Fri, 25 Dec 2026 02:33:52 +0000
Message-ID: <20261225023352.513286-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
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

The file backend opens its file with O_DSYNC and reports no write cache.
Because of this, the initiator never sends a flush, even for an fsync().

With fd_async_io=1, fd_execute_rw_aio() sets ki_flags only to
IOCB_DIRECT, and the O_DSYNC is lost. A write completes while its data
can still be in the volatile cache of the disk. If power loss occurs,
the data is lost.

Copy in the file flags.

This makes writes slower if the disk has a volatile cache. To avoid
this, also set fd_buffered_io=1: the write cache is reported and the
initiator flushes it.

Fixes: 769031c92c8b ("scsi: target: target/file: Add support of direct and async I/O")
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
Hit by FuzzyRAID, a fault injection tester for RAID.

Sashiko noted this problem in June in a review of
"scsi: target: Allow FUA if no write cache enabled":
https://lore.kernel.org/r/20260609203953.154771F00898@smtp.kernel.org

 drivers/target/target_core_file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/target_core_file.c b/drivers/target/target_core_file.c
index ab9824a4852f..ffb64e5eab5e 100644
--- a/drivers/target/target_core_file.c
+++ b/drivers/target/target_core_file.c
@@ -293,7 +293,7 @@ fd_execute_rw_aio(struct se_cmd *cmd, struct scatterlist *sgl, u32 sgl_nents,
 	aio_cmd->iocb.ki_pos = cmd->t_task_lba * dev->dev_attrib.block_size;
 	aio_cmd->iocb.ki_filp = file;
 	aio_cmd->iocb.ki_complete = cmd_rw_aio_complete;
-	aio_cmd->iocb.ki_flags = IOCB_DIRECT;
+	aio_cmd->iocb.ki_flags = file->f_iocb_flags | IOCB_DIRECT;
 
 	if (is_write && (cmd->se_cmd_flags & SCF_FUA))
 		aio_cmd->iocb.ki_flags |= IOCB_DSYNC;

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

