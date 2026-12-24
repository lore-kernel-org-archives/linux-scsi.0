Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.195.37.255
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105462;
	b=Fh+9vVV2nlZgAR2P+GosJzCktvZhsdR2iQmDS/ieq3PvMLk53PWqlbv69K7hmPGwbE7c
	 7FCFEs/9bp5VxskR12krvbrGBUwxNCrZ7PAjmwp4hB0dsUCGzwS4+CXCUTGdQasF6BuvP
	 qDlNu48UFWQ+9Z81tVhpxdmEti8Nuj2aeZOz+U8s5SGVS6YD7LWatmFJDz3Be/ffgtC33
	 HkOnfvuyNjGB1P3lFT6Ht/MzcqZv/OvHBvP49pENkPJy59+1MXHm3EXg9iHMb+pETrI4g
	 IXwgPaXDLUbyDX4/Jlj0eCKX6YndoTg1DAHYyMf17mACQJ6mpcFWceevDe2lNTsd0PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105462;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/ocmT7apyQxVbZSQEmwsKQUp2dmkmOAhxcKkUi8U3GQ=;
	b=WagdZkb81Cl+ThXcCeRJd1s5fA09E27jgzIPeKiIalpooWFTKyrq4l8KlSAMSyafbui+
	 OItFzc2SfGpdeNYBMowv2ojyzhRj3yV63n+JMUPpsOMlo1NIdsO75EKFIyiErlLytLJyJ
	 FklsS/uaNhiZoJpEzieW2HzpkNRSsAIu9Yhd9ybtb89Z/oufUyhASVHrDXRddm8mgNPlo
	 ps9MwfN93sQWv/UmbX+s/MSgd2cF4ZU/PgMyvS4PlRkJ6gHWj2kDfHBob2jBnx+UmnsRR
	 ZENDVaM7qABGSOUB3P9tuKTE2UTIIugyhsLjUSG2bAL8lfYU9XXBVaSVICL9phys/Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dreschner.net;
	spf=pass smtp.mailfrom=dreschner.net;
	dkim=pass header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=PrnVAcIG;
	arc=none smtp.remote-ip=159.195.37.255
Received: from server-g12.dreschner.net (server-g12.dreschner.net [159.195.37.255])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E47606A327;
	Thu, 24 Dec 2026 09:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45E47606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dreschner.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dreschner.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=PrnVAcIG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dreschner.net;
	s=202602; t=1798105460;
	bh=1quX2konvdc+RIQ7zd4VYM3uh9X/8iUsnTqfxaKMO10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PrnVAcIG14mDV5oJGbk7NwOmubhwx9Qq9XWFj8LkAdlz5fzmYupX0nifz6AVtIVkO
	 KXy0gFdaScEC5sGiMs8foya56U9AYEemLg/iyZPgkl+AKPNBxINyV65xzTtuRSyIm2
	 fP1doU3YU+lDy31tiExsWXeXCmdc/FrVrA+wWgQmblIc2AerHOap5CC7h97Ypzeiej
	 0Sstfr2S5zFqFmymoy2iO4p9XEa2CNk/RHQ4j5W99rqxj0xoHKIOAiIH+Zz5bfT6kB
	 om5nEqnxShD6vyPq9/b/Nq+C9BxdCled8GqatkAo4JudyGeOYM8G6Ld281BZRpG8I6
	 uhLaUQtufZ0vsOHOTkESHGmn5cE293hFDZWNfa6cB8SCHbR552WchkPxFINYuu7E/S
	 14B1rjB0cX0E0J+QKPhbvI1JEg56GuoMAYjAg8wr9A5ewGI6CeeWL12lNXM8Ey5ewN
	 2Bp11Vf3Vt2dCkmfhcorB+3hD1R5UaXfz8LTc8+UuYeT0KyVMHwSdRA69fO/JLMyfo
	 SO6UGZB3BrQaZQeBm7lTNSenDTVf88cZkoRPRNWb4HgJwE7KZH0yrueSGg5J38sGEG
	 x2Bhoc6tung33Qp6AiudLhRe8EP4XHU/5DMDPzEdjWiBlWXgxjEAgnzgMRQSU47aaJ
	 Podm+L5lRWqcPUKMH0+zw4dU=
Received: from tuxedo.lan.heidelberg.dreschner.net (p5dc2d0f4.dip0.t-ipconnect.de [93.194.208.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by server-g12.dreschner.net (Postfix) with ESMTPSA id 3F87E5F912;
	Thu, 24 Dec 2026 10:44:20 +0100 (CET)
From: David Dreschner <kernel-2026@dreschner.net>
To: dlemoal@kernel.org,
	cassel@kernel.org
Cc: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org,
	linux-ide@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Dreschner <kernel-2026@dreschner.net>
Subject: [PATCH v2 2/2] ata: libata-scsi: avoid stalls when switching between PMP links
Date: Thu, 24 Dec 2026 10:44:06 +0100
Message-ID: <20261224094406.3659364-3-kernel-2026@dreschner.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224094406.3659364-1-kernel-2026@dreschner.net>
References: <20261224094406.3659364-1-kernel-2026@dreschner.net>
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

Behind a port multiplier with command-based switching, only one device can
have active commands. libata refuses commands for the others with
SCSI_MLQUEUE_HOST_BUSY. When the port becomes idle, often nothing reruns
their queues, so they wait 4 to 8 ms for the blk-mq retry (HZ=250).
host_blocked also stops the device that is using the port.

Rerun the queues of the other links when the port becomes idle, and return
SCSI_MLQUEUE_DEVICE_BUSY to block only the refused device. Each change
alone made some workloads slower.

4 KiB random reads per second on two SATA SSDs behind an ASM1092R:

                     before           after
  both, QD1     7383 + 7364     7437 + 7440
  both, QD8     8861 + 8836   20675 + 21126

The downside: a device with one small command at a time now gets only one
turn per batch of the other device. 4 KiB reads (QD1) on one device and
256 KiB writes (QD16) on the other, in a VM with a simulated port
multiplier:

                      before       after
  reads per second      1994          83
  longest read         48 ms       20 ms
  writes            144 MB/s    293 MB/s

Claude Code (claude-opus-5-5 and claude-opus-5-6) found the cause, wrote
the patch and this changelog, and tested it in a VM.

Signed-off-by: David Dreschner <kernel-2026@dreschner.net>
---
 drivers/ata/libata-scsi.c | 44 ++++++++++++++++++++++++++++++++++++---
 include/linux/libata.h    |  1 +
 2 files changed, 42 insertions(+), 3 deletions(-)

diff --git a/drivers/ata/libata-scsi.c b/drivers/ata/libata-scsi.c
index cd3d9731d..6322bb6c1 100644
--- a/drivers/ata/libata-scsi.c
+++ b/drivers/ata/libata-scsi.c
@@ -1831,6 +1831,40 @@ enum scsi_timeout_action ata_scsi_requeue_deferred_qc(struct ata_port *ap,
 	return action;
 }
 
+static void ata_scsi_run_link_queue(struct ata_link *link)
+{
+	/* Cleared under ap->lock before the sdev is freed. */
+	struct scsi_device *sdev = link->device[0].sdev;
+
+	if (sdev)
+		scsi_device_run_queue(sdev);
+}
+
+/*
+ * If the port is idle and a command was refused with ATA_DEFER_PORT, run the
+ * queues of all links other than @link, which just completed a command. Start
+ * with the links after it: a fixed order could starve the last links.
+ */
+static void ata_scsi_run_deferred_links(struct ata_link *link)
+{
+	struct ata_port *ap = link->ap;
+	struct ata_link *other;
+
+	if (!(ap->pflags & ATA_PFLAG_PORT_DEFERRED) || ap->nr_active_links)
+		return;
+
+	ap->pflags &= ~ATA_PFLAG_PORT_DEFERRED;
+
+	ata_for_each_link(other, ap, EDGE) {
+		if (other->pmp > link->pmp)
+			ata_scsi_run_link_queue(other);
+	}
+	ata_for_each_link(other, ap, EDGE) {
+		if (other->pmp < link->pmp)
+			ata_scsi_run_link_queue(other);
+	}
+}
+
 static void ata_scsi_schedule_deferred_qc(struct ata_link *link)
 {
 	struct ata_queued_cmd *qc = link->deferred_qc;
@@ -1838,6 +1872,8 @@ static void ata_scsi_schedule_deferred_qc(struct ata_link *link)
 
 	lockdep_assert_held(ap->lock);
 
+	ata_scsi_run_deferred_links(link);
+
 	/*
 	 * If we have a deferred qc, then qc_defer() is defined and we can use
 	 * this callback to determine if this qc is good to go, unless EH has
@@ -1958,7 +1994,9 @@ static int ata_scsi_qc_issue(struct ata_port *ap, struct ata_queued_cmd *qc)
 		ret = SCSI_MLQUEUE_DEVICE_BUSY;
 		goto free_qc;
 	case ATA_DEFER_PORT:
-		ret = SCSI_MLQUEUE_HOST_BUSY;
+		/* Block only this device, not the one using the port. */
+		ap->pflags |= ATA_PFLAG_PORT_DEFERRED;
+		ret = SCSI_MLQUEUE_DEVICE_BUSY;
 		goto free_qc;
 	default:
 		WARN_ON_ONCE(1);
@@ -2014,8 +2052,8 @@ static int ata_scsi_qc_issue(struct ata_port *ap, struct ata_queued_cmd *qc)
  *	spin_lock_irqsave(host lock)
  *
  *	RETURNS:
- *	0 on success, SCSI_ML_QUEUE_DEVICE_BUSY or SCSI_MLQUEUE_HOST_BUSY if the
- *	command needs to be deferred.
+ *	0 on success, SCSI_MLQUEUE_DEVICE_BUSY if the command needs to be
+ *	deferred.
  */
 static int ata_scsi_translate(struct ata_device *dev, struct scsi_cmnd *cmd,
 			      ata_xlat_func_t xlat_func, struct ata_port *ap)
diff --git a/include/linux/libata.h b/include/linux/libata.h
index f2fd0899c..78ff0aff3 100644
--- a/include/linux/libata.h
+++ b/include/linux/libata.h
@@ -276,6 +276,7 @@ enum {
 	ATA_PFLAG_PIO32		= (1 << 20),  /* 32bit PIO */
 	ATA_PFLAG_PIO32CHANGE	= (1 << 21),  /* 32bit PIO can be turned on/off */
 	ATA_PFLAG_EXTERNAL	= (1 << 22),  /* eSATA/external port */
+	ATA_PFLAG_PORT_DEFERRED	= (1 << 23),  /* cmd refused, port was busy */
 
 	/* struct ata_queued_cmd flags */
 	ATA_QCFLAG_ACTIVE	= (1 << 0), /* cmd not yet ack'd to scsi lyer */
-- 
2.56.1

