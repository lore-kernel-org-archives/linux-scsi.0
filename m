Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181415;
	b=4CziNjKzhGhi+MjgUOsKXX5vFatSrlEphLmdXm8Y/F6CSLnNISd8bH0I1FwY+ekMswnN
	 277YfI82nVbH3rUryWn/FztlAoT9fiF94fUoUis2Ohls/Z/qb+vPgGSl78fgS1PTlwsdW
	 IwIUtAimYCBap7yCGW56+zo8x1/UhdXizP8635knM5dDuwRHj1gp9lWnDE4NXZfGLax6j
	 Uz6z/IO5q7n5ULrpgCIVhwWTAT4xl5bM4IstPkh9pK1qC2r20Q0MDPzsl22pxXOppnudN
	 Ol5tdx473hVf/1nd6iyLwsVPuymsZ7rxdJAF7jJP/JSCfxHYTvHWQr5jpV36bwpRLTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o4aFxtN1PpPaThkfTv9Jq4w5XHb+qDVLS/k9Yn1QV04=;
	b=IAxXqQjOdTUTm1UbS+obKYDb44xGpKwUzj0Wu/bl6ja3bxusZ70MGoCGqmIWiGTaq5Ip
	 uIwGI2BlNR85lZX3HorA0MHXRptmWXIKJcZlPxR900hpJF/0F/8xasc1RejIhwfT8fry5
	 PThW1Y2Dgl479NPpWiTP/Iuv8tL9QgpO+o23ro+9B7XuzQL8QTo708ImlZBj7YsPsGuYe
	 mc5Xc4Vmczj8O1GaHBdVY6Acav6phV7B5Qna/qxRRNsW803uuDuoQt2O9iZoBrCGbOFkq
	 RFWgRX1I4sXg2dXy1yWy2/qVsJlGd7/kSSLw1K4zkuPixNO5/LYwMcJ2s7xRoMxp2Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Es2Y8eCG;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403E0606A68E
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 03:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403E0606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Es2Y8eCG
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a32576da88so7228768f8f.3
        for <linux-scsi@vger.kernel.org>; Tue, 01 Dec 2026 19:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181414; x=1796786214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o4aFxtN1PpPaThkfTv9Jq4w5XHb+qDVLS/k9Yn1QV04=;
        b=Es2Y8eCGirweUOrV/q/sNry8qukJu8+gnip2wnqYTZ3RMKjwpu97GWdfb/W/FN575m
         N2zhqCaoPlC1g790awW989XmMnVL1YDf48FMpaD8JgoGsRGoGTyod7DS4rg949IG8tWb
         wJ4rQ962b/VKJLroREy4iUrkWInPy1rU3uPtYsYyCjT9dSIwpBdPx6SB1POdwHQKn6+B
         ZIQJKRJEhbWUaaGP6Zwykvk7WmDoXwsyRld51PWkZK6B7y20cu1tRMyrIO20eraM0cX3
         YKKwsoXz78yuaZE4/wHjJq6+wiYY+dgynMm+Z5qVnhXCT0WfCeAtemwGUqeY1h2aNxc9
         FyeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181414; x=1796786214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o4aFxtN1PpPaThkfTv9Jq4w5XHb+qDVLS/k9Yn1QV04=;
        b=bxIXTQoio6T1BQ9pvZaZnjBQRlKQyX4TCc5QztJTkpVOaFcoD3VeGfsFr0v4gjA5XR
         6QTQHJ5vCeVLHp2cFAEPsYdvIBU3RRxcJ5+32291/2UVPCu0P+Uet/VukNb+/PZPtPJC
         /JhXbysrDyYW0bfct+2GA7uMJN1MPH1DSXr078FlZYoQV52OZ0Si4knZqXXurVMGR4J5
         cd+a6+hzWdM5APl493K/buswmtokjQEAwZPfnnk6EvXas4+vSrgtGVX7zgGfvbxH7Aao
         ksNENhpB9nyxWRhOHcAXLk0lMhUrP/3OIsAPKHyHui8cceXRCfuUns4TpIonlDDsqeh0
         G1Lg==
X-Forwarded-Encrypted: i=1; AL+hErEKKv8zuwr5bM50PG1ngV1Ugao7yt8q6cJi6y1PSBBSX/i6jHpkmPWtxJFqd0tgTKinbPSOafQH2Ivr@vger.kernel.org
X-Gm-Message-State: APuU4Z8J8Ttxi2keQJEcwZtG0WeDiqIILxKjbyJbzPheD/hRnLbQFhRZ
	uTxOOXiVrtaM1a9q5em89RrgdokPekBcR9Szp1nekIWLd33FRYtMrnjp
X-Gm-Gg: AZFdTZd47cgS3oKA5yP1mrXTW5Lg0+zPift3cxzIbFWW0fUfU2b+dYwC9RT57Q4MLtw
	wGpA6dkuYXIwCxKHodIf3ISYvZHf5NsVSquxI/k7Erkr8BXpiPgq1auPCYYaqyVYwZoSccqlmsq
	gkiil1fgJQtaHpXib5zx/Dnk6pjms+CXNisAEOsyAeBHwv0A46OI+YixT+d9l8kN9Lf2GRA/Dsk
	PLc0cU1vbTHFC3Zk4vY+12PVmwHo67816kO25hT9XdfcUzqNiGq1wsFmUgu0QE4AyWHAJZrcNE2
	GKK/WoDmRmmuRyAZeH78ZBMl2vct3DsmQoQ8b/+BZlw0P7ZRpUpgdmCWZu3eJ4upWK3KI5MZfXx
	XUa5UOvupKLAt6VVXFoj10SwtnpP/X1zwrGl7oqMiO6bMjFJU4b8KygZKMXzGmAwaH/I4imFR4R
	IG5IGnxSWCCVAZkRTKTsA04Z0M7uRjTX8aKXfKHn+k55T1ET9YTWX8NXmOwDtT7vqFv0/gyznff
	K52NKtXyES752ryl7rvjybwLmzrZg11bBD4yD5I3f6vd6HPWb44q2E0OYcOyt4aWCf9EAUSAz38
	rwluP6nqy3jPHyDSKisxAnWfPEYzkUs71MTGgw==
X-Received: by 2002:a05:6000:616:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4abb5db73c9mr86703863f8f.34.1796181413539;
        Tue, 01 Dec 2026 19:16:53 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.16.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:53 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	"Juergen E. Fischer" <fischer@norbit.de>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Varun Prakash <varun@chelsio.com>,
	Oliver Neukum <oliver@neukum.org>,
	Ali Akcaagac <aliakc@web.de>,
	Jamie Lenehan <lenehan@twibble.org>,
	Finn Thain <fthain@linux-m68k.org>,
	Michael Schmitz <schmitzmic@gmail.com>,
	Lee Duncan <lduncan@suse.com>,
	Chris Leech <cleech@redhat.com>,
	Mike Christie <michael.christie@oracle.com>,
	GOTO Masanori <gotom@debian.or.jp>,
	YOKOTA Hiroshi <yokota@netlab.is.tsukuba.ac.jp>,
	Matthew Wilcox <willy@infradead.org>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	linux-scsi@vger.kernel.org,
	open-iscsi@googlegroups.com,
	xen-devel@lists.xenproject.org
Subject: [RFC PATCH v2 01/13] scsi: core: Add dma_boundary_page for page-size DMA boundaries
Date: Wed,  2 Dec 2026 03:16:22 +0000
Message-ID: <20261202031647.1690622-2-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so scsi_host_template instances, which are static const,
cannot set .dma_boundary = PAGE_SIZE - 1.

Add a dma_boundary_page flag to struct scsi_host_template. When set,
scsi_host_alloc() uses PAGE_SIZE - 1 as the DMA boundary, taking
precedence over .dma_boundary. Convert the drivers that used PAGE_SIZE -
1 (aha152x, cxgb3i, cxgb4i, dc395x, dmx3191d, fdomain, g_NCR5380,
iscsi_tcp, mvumi, nsp32, nsp_cs, qlogic_stub, qlogicfas, stex and uas)
to use the flag.

Fix the remaining compile-time uses. In ncr53c8xx and sym53c8xx_2, test
PAGE_SIZE_MIN in #if and size the m_pool h[] array from PAGE_SHIFT_MAX.
In sym_hipd.h add SYM_MEM_CLUSTER_SHIFT_MIN/MAX and
SYM_MEM_CLUSTER_SIZE_MIN, and clamp SYM_CONF_MAX_QUEUE against the
smallest cluster size. In xen-scsifront, size the shadow arrays and the
gref array from PAGE_SIZE_MAX and PAGE_SIZE_MIN, and set can_queue in
scsifront_probe() instead of the static template.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/scsi/aha152x.c              |  2 +-
 drivers/scsi/cxgbi/cxgb3i/cxgb3i.c  |  2 +-
 drivers/scsi/cxgbi/cxgb4i/cxgb4i.c  |  2 +-
 drivers/scsi/dc395x.c               |  2 +-
 drivers/scsi/dmx3191d.c             |  2 +-
 drivers/scsi/fdomain.c              |  2 +-
 drivers/scsi/g_NCR5380.c            |  2 +-
 drivers/scsi/hosts.c                |  4 +++-
 drivers/scsi/iscsi_tcp.c            |  2 +-
 drivers/scsi/mvumi.c                |  2 +-
 drivers/scsi/ncr53c8xx.c            |  4 ++--
 drivers/scsi/nsp32.c                |  2 +-
 drivers/scsi/pcmcia/nsp_cs.c        |  2 +-
 drivers/scsi/pcmcia/qlogic_stub.c   |  2 +-
 drivers/scsi/qlogicfas.c            |  2 +-
 drivers/scsi/stex.c                 |  2 +-
 drivers/scsi/sym53c8xx_2/sym_hipd.h |  9 ++++++---
 drivers/scsi/xen-scsifront.c        | 12 ++++++++----
 include/scsi/scsi_host.h            |  7 +++++++
 19 files changed, 40 insertions(+), 24 deletions(-)

diff --git a/drivers/scsi/aha152x.c b/drivers/scsi/aha152x.c
index d751dc8093cc..fe5b334ec456 100644
--- a/drivers/scsi/aha152x.c
+++ b/drivers/scsi/aha152x.c
@@ -2954,7 +2954,7 @@ static const struct scsi_host_template aha152x_driver_template = {
 	.can_queue			= 1,
 	.this_id			= 7,
 	.sg_tablesize			= SG_ALL,
-	.dma_boundary			= PAGE_SIZE - 1,
+	.dma_boundary_page		= 1,
 	.cmd_size			= sizeof(struct aha152x_cmd_priv),
 };
 
diff --git a/drivers/scsi/cxgbi/cxgb3i/cxgb3i.c b/drivers/scsi/cxgbi/cxgb3i/cxgb3i.c
index 69de9657f7cb..d6eccebf4578 100644
--- a/drivers/scsi/cxgbi/cxgb3i/cxgb3i.c
+++ b/drivers/scsi/cxgbi/cxgb3i/cxgb3i.c
@@ -95,7 +95,7 @@ static const struct scsi_host_template cxgb3i_host_template = {
 	.eh_device_reset_handler = iscsi_eh_device_reset,
 	.eh_target_reset_handler = iscsi_eh_recover_target,
 	.target_alloc	= iscsi_target_alloc,
-	.dma_boundary	= PAGE_SIZE - 1,
+	.dma_boundary_page = 1,
 	.this_id	= -1,
 	.track_queue_depth = 1,
 	.cmd_size	= sizeof(struct iscsi_cmd),
diff --git a/drivers/scsi/cxgbi/cxgb4i/cxgb4i.c b/drivers/scsi/cxgbi/cxgb4i/cxgb4i.c
index 42676627c3af..8545cce3cb8f 100644
--- a/drivers/scsi/cxgbi/cxgb4i/cxgb4i.c
+++ b/drivers/scsi/cxgbi/cxgb4i/cxgb4i.c
@@ -113,7 +113,7 @@ static struct scsi_host_template cxgb4i_host_template = {
 	.eh_device_reset_handler = iscsi_eh_device_reset,
 	.eh_target_reset_handler = iscsi_eh_recover_target,
 	.target_alloc	= iscsi_target_alloc,
-	.dma_boundary	= PAGE_SIZE - 1,
+	.dma_boundary_page = 1,
 	.this_id	= -1,
 	.track_queue_depth = 1,
 	.cmd_size	= sizeof(struct iscsi_cmd),
diff --git a/drivers/scsi/dc395x.c b/drivers/scsi/dc395x.c
index 5a4f2713dcfa..8738122907cf 100644
--- a/drivers/scsi/dc395x.c
+++ b/drivers/scsi/dc395x.c
@@ -3942,7 +3942,7 @@ static const struct scsi_host_template dc395x_driver_template = {
 	.cmd_per_lun            = DC395x_MAX_CMD_PER_LUN,
 	.eh_abort_handler       = dc395x_eh_abort,
 	.eh_bus_reset_handler   = dc395x_eh_bus_reset,
-	.dma_boundary		= PAGE_SIZE - 1,
+	.dma_boundary_page	= 1,
 };
 
 
diff --git a/drivers/scsi/dmx3191d.c b/drivers/scsi/dmx3191d.c
index d6d091b2f3c7..c6ef207ec816 100644
--- a/drivers/scsi/dmx3191d.c
+++ b/drivers/scsi/dmx3191d.c
@@ -51,7 +51,7 @@ static const struct scsi_host_template dmx3191d_driver_template = {
 	.this_id		= 7,
 	.sg_tablesize		= SG_ALL,
 	.cmd_per_lun		= 2,
-	.dma_boundary		= PAGE_SIZE - 1,
+	.dma_boundary_page	= 1,
 	.cmd_size		= sizeof(struct NCR5380_cmd),
 };
 
diff --git a/drivers/scsi/fdomain.c b/drivers/scsi/fdomain.c
index b5766f752cdd..06cc2384e225 100644
--- a/drivers/scsi/fdomain.c
+++ b/drivers/scsi/fdomain.c
@@ -508,7 +508,7 @@ static const struct scsi_host_template fdomain_template = {
 	.can_queue		= 1,
 	.this_id		= 7,
 	.sg_tablesize		= 64,
-	.dma_boundary		= PAGE_SIZE - 1,
+	.dma_boundary_page	= 1,
 	.cmd_size		= sizeof(struct scsi_pointer),
 };
 
diff --git a/drivers/scsi/g_NCR5380.c b/drivers/scsi/g_NCR5380.c
index 41731a7304dd..95ad0b0fbfa7 100644
--- a/drivers/scsi/g_NCR5380.c
+++ b/drivers/scsi/g_NCR5380.c
@@ -702,7 +702,7 @@ static const struct scsi_host_template driver_template = {
 	.this_id		= 7,
 	.sg_tablesize		= SG_ALL,
 	.cmd_per_lun		= 2,
-	.dma_boundary		= PAGE_SIZE - 1,
+	.dma_boundary_page	= 1,
 	.cmd_size		= sizeof(struct NCR5380_cmd),
 	.max_sectors		= 128,
 };
diff --git a/drivers/scsi/hosts.c b/drivers/scsi/hosts.c
index e8361ba65564..108940d2e230 100644
--- a/drivers/scsi/hosts.c
+++ b/drivers/scsi/hosts.c
@@ -511,7 +511,9 @@ struct Scsi_Host *scsi_host_alloc(const struct scsi_host_template *sht, int priv
 	/*
 	 * assume a 4GB boundary, if not set
 	 */
-	if (sht->dma_boundary)
+	if (sht->dma_boundary_page)
+		shost->dma_boundary = PAGE_SIZE - 1;
+	else if (sht->dma_boundary)
 		shost->dma_boundary = sht->dma_boundary;
 	else
 		shost->dma_boundary = 0xffffffff;
diff --git a/drivers/scsi/iscsi_tcp.c b/drivers/scsi/iscsi_tcp.c
index 9260b1c9b0e0..31dcef428df8 100644
--- a/drivers/scsi/iscsi_tcp.c
+++ b/drivers/scsi/iscsi_tcp.c
@@ -1038,7 +1038,7 @@ static const struct scsi_host_template iscsi_sw_tcp_sht = {
 	.eh_abort_handler       = iscsi_eh_abort,
 	.eh_device_reset_handler= iscsi_eh_device_reset,
 	.eh_target_reset_handler = iscsi_eh_recover_target,
-	.dma_boundary		= PAGE_SIZE - 1,
+	.dma_boundary_page	= 1,
 	.sdev_configure		= iscsi_sw_tcp_sdev_configure,
 	.proc_name		= "iscsi_tcp",
 	.this_id		= -1,
diff --git a/drivers/scsi/mvumi.c b/drivers/scsi/mvumi.c
index 91c2db697c69..f984ec25b5d5 100644
--- a/drivers/scsi/mvumi.c
+++ b/drivers/scsi/mvumi.c
@@ -2177,7 +2177,7 @@ static const struct scsi_host_template mvumi_template = {
 	.eh_timed_out = mvumi_timed_out,
 	.eh_host_reset_handler = mvumi_host_reset,
 	.bios_param = mvumi_bios_param,
-	.dma_boundary = PAGE_SIZE - 1,
+	.dma_boundary_page = 1,
 	.this_id = -1,
 	.cmd_size = sizeof(struct mvumi_cmd_priv),
 };
diff --git a/drivers/scsi/ncr53c8xx.c b/drivers/scsi/ncr53c8xx.c
index 5369ca3fe4fd..dc010e65fe73 100644
--- a/drivers/scsi/ncr53c8xx.c
+++ b/drivers/scsi/ncr53c8xx.c
@@ -184,7 +184,7 @@ static inline struct list_head *ncr_list_pop(struct list_head *head)
 */
 
 #define MEMO_SHIFT	4	/* 16 bytes minimum memory chunk */
-#if PAGE_SIZE >= 8192
+#if PAGE_SIZE_MIN >= 8192
 #define MEMO_PAGE_ORDER	0	/* 1 PAGE  maximum */
 #else
 #define MEMO_PAGE_ORDER	1	/* 2 PAGES maximum */
@@ -221,7 +221,7 @@ typedef struct m_pool {		/* Memory pool of a given kind */
 	int nump;
 	m_vtob_s *(vtob[VTOB_HASH_SIZE]);
 	struct m_pool *next;
-	struct m_link h[PAGE_SHIFT-MEMO_SHIFT+MEMO_PAGE_ORDER+1];
+	struct m_link h[PAGE_SHIFT_MAX-MEMO_SHIFT+MEMO_PAGE_ORDER+1];
 } m_pool_s;
 
 static void *___m_alloc(m_pool_s *mp, int size)
diff --git a/drivers/scsi/nsp32.c b/drivers/scsi/nsp32.c
index 98550c73d8a0..b73dc38a0d03 100644
--- a/drivers/scsi/nsp32.c
+++ b/drivers/scsi/nsp32.c
@@ -270,7 +270,7 @@ static const struct scsi_host_template nsp32_template = {
 	.sg_tablesize			= NSP32_SG_SIZE,
 	.max_sectors			= 128,
 	.this_id			= NSP32_HOST_SCSIID,
-	.dma_boundary			= PAGE_SIZE - 1,
+	.dma_boundary_page		= 1,
 	.eh_abort_handler		= nsp32_eh_abort,
 	.eh_host_reset_handler		= nsp32_eh_host_reset,
 /*	.highmem_io			= 1, */
diff --git a/drivers/scsi/pcmcia/nsp_cs.c b/drivers/scsi/pcmcia/nsp_cs.c
index ae70fda96ae9..ecd40c9f82f6 100644
--- a/drivers/scsi/pcmcia/nsp_cs.c
+++ b/drivers/scsi/pcmcia/nsp_cs.c
@@ -87,7 +87,7 @@ static struct scsi_host_template nsp_driver_template = {
 	.can_queue		 = 1,
 	.this_id		 = NSP_INITIATOR_ID,
 	.sg_tablesize		 = SG_ALL,
-	.dma_boundary		 = PAGE_SIZE - 1,
+	.dma_boundary_page	 = 1,
 	.cmd_size		 = sizeof(struct scsi_pointer),
 };
 
diff --git a/drivers/scsi/pcmcia/qlogic_stub.c b/drivers/scsi/pcmcia/qlogic_stub.c
index 5d8a434d3f66..d3f543703b9b 100644
--- a/drivers/scsi/pcmcia/qlogic_stub.c
+++ b/drivers/scsi/pcmcia/qlogic_stub.c
@@ -75,7 +75,7 @@ static struct scsi_host_template qlogicfas_driver_template = {
 	.can_queue		= 1,
 	.this_id		= -1,
 	.sg_tablesize		= SG_ALL,
-	.dma_boundary		= PAGE_SIZE - 1,
+	.dma_boundary_page	= 1,
 };
 
 /*====================================================================*/
diff --git a/drivers/scsi/qlogicfas.c b/drivers/scsi/qlogicfas.c
index 8f05e3707d69..929e25ea928e 100644
--- a/drivers/scsi/qlogicfas.c
+++ b/drivers/scsi/qlogicfas.c
@@ -197,7 +197,7 @@ static struct scsi_host_template qlogicfas_driver_template = {
 	.can_queue		= 1,
 	.this_id		= -1,
 	.sg_tablesize		= SG_ALL,
-	.dma_boundary		= PAGE_SIZE - 1,
+	.dma_boundary_page	= 1,
 };
 
 static __init int qlogicfas_init(void)
diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
index d4899816f7dc..988f2c3dee96 100644
--- a/drivers/scsi/stex.c
+++ b/drivers/scsi/stex.c
@@ -1484,7 +1484,7 @@ static const struct scsi_host_template driver_template = {
 	.eh_abort_handler		= stex_abort,
 	.eh_host_reset_handler		= stex_reset,
 	.this_id			= -1,
-	.dma_boundary			= PAGE_SIZE - 1,
+	.dma_boundary_page		= 1,
 };
 
 static const struct pci_device_id stex_pci_tbl[] = {
diff --git a/drivers/scsi/sym53c8xx_2/sym_hipd.h b/drivers/scsi/sym53c8xx_2/sym_hipd.h
index aa365e8ba66f..4f17d91215cb 100644
--- a/drivers/scsi/sym53c8xx_2/sym_hipd.h
+++ b/drivers/scsi/sym53c8xx_2/sym_hipd.h
@@ -142,6 +142,8 @@
 
 #define SYM_MEM_PAGE_ORDER 0	/* 1 PAGE  maximum */
 #define SYM_MEM_CLUSTER_SHIFT	(PAGE_SHIFT+SYM_MEM_PAGE_ORDER)
+#define SYM_MEM_CLUSTER_SHIFT_MIN	(PAGE_SHIFT_MIN+SYM_MEM_PAGE_ORDER)
+#define SYM_MEM_CLUSTER_SHIFT_MAX	(PAGE_SHIFT_MAX+SYM_MEM_PAGE_ORDER)
 #define SYM_MEM_FREE_UNUSED	/* Free unused pages immediately */
 /*
  *  Shortest memory chunk is (1<<SYM_MEM_SHIFT), currently 16.
@@ -165,9 +167,10 @@
 #define	SYM_CONF_MAX_START (SYM_CONF_MAX_QUEUE-2)
 #endif
 
-#if	SYM_CONF_MAX_QUEUE > SYM_MEM_CLUSTER_SIZE/8
+#define SYM_MEM_CLUSTER_SIZE_MIN	(1UL << SYM_MEM_CLUSTER_SHIFT_MIN)
+#if	SYM_CONF_MAX_QUEUE > SYM_MEM_CLUSTER_SIZE_MIN/8
 #undef	SYM_CONF_MAX_QUEUE
-#define	SYM_CONF_MAX_QUEUE (SYM_MEM_CLUSTER_SIZE/8)
+#define	SYM_CONF_MAX_QUEUE (SYM_MEM_CLUSTER_SIZE_MIN/8)
 #undef	SYM_CONF_MAX_START
 #define	SYM_CONF_MAX_START (SYM_CONF_MAX_QUEUE-2)
 #endif
@@ -1158,7 +1161,7 @@ typedef struct sym_m_pool {
 	int nump;
 	m_vtob_p vtob[VTOB_HASH_SIZE];
 	struct sym_m_pool *next;
-	struct sym_m_link h[SYM_MEM_CLUSTER_SHIFT - SYM_MEM_SHIFT + 1];
+	struct sym_m_link h[SYM_MEM_CLUSTER_SHIFT_MAX - SYM_MEM_SHIFT + 1];
 } *m_pool_p;
 
 /*
diff --git a/drivers/scsi/xen-scsifront.c b/drivers/scsi/xen-scsifront.c
index b37657953245..d00306670734 100644
--- a/drivers/scsi/xen-scsifront.c
+++ b/drivers/scsi/xen-scsifront.c
@@ -68,10 +68,14 @@
 #define VSCSIIF_MAX_LUN             255
 
 #define VSCSIIF_RING_SIZE	__CONST_RING_SIZE(vscsiif, PAGE_SIZE)
+#define VSCSIIF_RING_SIZE_MAX	__CONST_RING_SIZE(vscsiif, PAGE_SIZE_MAX)
 #define VSCSIIF_MAX_REQS	VSCSIIF_RING_SIZE
+#define VSCSIIF_MAX_REQS_MAX	VSCSIIF_RING_SIZE_MAX
 
 #define vscsiif_grants_sg(_sg)	(PFN_UP((_sg) *		\
 				sizeof(struct scsiif_request_segment)))
+#define vscsiif_grants_sg_max(_sg)				\
+	DIV_ROUND_UP((_sg) * sizeof(struct scsiif_request_segment), PAGE_SIZE_MIN)
 
 struct vscsifrnt_shadow {
 	/* command between backend and frontend */
@@ -96,7 +100,7 @@ struct vscsifrnt_shadow {
 
 	/* Requested struct scsi_cmnd is stored from kernel. */
 	struct scsi_cmnd *sc;
-	int gref[vscsiif_grants_sg(SG_ALL) + SG_ALL];
+	int gref[vscsiif_grants_sg_max(SG_ALL) + SG_ALL];
 };
 
 struct vscsifrnt_info {
@@ -117,8 +121,8 @@ struct vscsifrnt_info {
 	struct vscsiif_response	ring_rsp;
 
 	spinlock_t shadow_lock;
-	DECLARE_BITMAP(shadow_free_bitmap, VSCSIIF_MAX_REQS);
-	struct vscsifrnt_shadow *shadow[VSCSIIF_MAX_REQS];
+	DECLARE_BITMAP(shadow_free_bitmap, VSCSIIF_MAX_REQS_MAX);
+	struct vscsifrnt_shadow *shadow[VSCSIIF_MAX_REQS_MAX];
 
 	/* Following items are protected by the host lock. */
 	wait_queue_head_t wq_sync;
@@ -781,7 +785,6 @@ static const struct scsi_host_template scsifront_sht = {
 	.sdev_configure		= scsifront_sdev_configure,
 	.sdev_destroy		= scsifront_sdev_destroy,
 	.cmd_per_lun		= VSCSIIF_DEFAULT_CMD_PER_LUN,
-	.can_queue		= VSCSIIF_MAX_REQS,
 	.this_id		= -1,
 	.cmd_size		= sizeof(struct vscsifrnt_shadow),
 	.sg_tablesize		= VSCSIIF_SG_TABLESIZE,
@@ -924,6 +927,7 @@ static int scsifront_probe(struct xenbus_device *dev,
 
 	snprintf(name, TASK_COMM_LEN, "vscsiif.%d", host->host_no);
 
+	host->can_queue   = VSCSIIF_MAX_REQS;
 	host->max_id      = VSCSIIF_MAX_TARGET;
 	host->max_channel = 0;
 	host->max_lun     = VSCSIIF_MAX_LUN;
diff --git a/include/scsi/scsi_host.h b/include/scsi/scsi_host.h
index daaf1247673f..d293e41a4f9c 100644
--- a/include/scsi/scsi_host.h
+++ b/include/scsi/scsi_host.h
@@ -431,6 +431,13 @@ struct scsi_host_template {
 	 */
 	unsigned long dma_boundary;
 
+	/*
+	 * Set to use PAGE_SIZE - 1 as the DMA boundary. Unlike a fixed
+	 * @dma_boundary this tracks the run-time page size. Takes
+	 * precedence over @dma_boundary.
+	 */
+	unsigned dma_boundary_page:1;
+
 	unsigned long virt_boundary_mask;
 
 	/*
