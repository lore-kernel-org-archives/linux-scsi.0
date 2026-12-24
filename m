Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.195.37.255
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105460;
	b=3MWkDQFHpl63hHl00uJsefla6eZCBhUqudk/6mHhEtmI57+rsIqNi1lAOKzXKpWk41hu
	 IjoU+lLqRsrZK09Hi7sfVVH0/1R7U7G1UhxZwllNMWDvsBP3mET2fTDwNogHNC7HV25KS
	 K5SlLLWbHBwqTa1zyeT1LryEL3p8D6vK8GwaCb7ox/bxoQPAncoh4bw3z4x/LKbJNWO8Z
	 7Fgoz7F1oXU+uRzeADchB8skKWk8T5NCvM2PuGTE7wvjMwh4yaOwplUti3+dMukhQ+rwL
	 j/wlIzI4FJREM1GoIn2Gh7l4J4haeMzplGADe4fczXRUCvw2vjYopzHjKU6rycnMEOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105460;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kmTCJiNKKmnu9quLLzurzvqEm/KzPF9kNGfw8v4QPMA=;
	b=i+2JkRuICNChEtNoHrJiyDA4V29sewKYiBq69+TiivoL9Gr76miQjJ5OVUZ+b5ZqsxHA
	 L3L/FaiYj2T8aHwKdowv6HPJ6pFoGK+ZnR/DM8PyA8zsTlTrJQeScHTVMbuu4CDY2bZZp
	 at2D4Sr6n15TPwDECMt71RLtcPPzhVRWedq4lXJxmm3t4GMtPhZN/zvKrXCvV9MdOshqa
	 oCcn5liUgLUGaV535u7ZHK9K3H6QUTs99Ao4Ql4iNDV1Mxg/GMnrwcf8JR9tiyETARA1Z
	 rX06o9GvzsH7d+GfQomEs6bMjPmY2ioXqAy9ksEufCCO4cbUrHJl8zg2yIuLv61FNzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dreschner.net;
	spf=pass smtp.mailfrom=dreschner.net;
	dkim=pass header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=XucHecy6;
	arc=none smtp.remote-ip=159.195.37.255
Received: from server-g12.dreschner.net (server-g12.dreschner.net [159.195.37.255])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C22B2606A333;
	Thu, 24 Dec 2026 09:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C22B2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dreschner.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dreschner.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=XucHecy6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dreschner.net;
	s=202602; t=1798105457;
	bh=j0jj8hhN66cfjp8u3zf61ITYVlO2RtDQauldZfYq6l0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=XucHecy6UmYnA+F+m9dH0rT+61gdaKw7F1xxp9CT8vtTaCYhQHvI2/f44aTc3LNEg
	 dNnT+TMlaqtyPQtCiV2t8GjYWUzmCaVUzot4MU2y3lBRlTYGPK5p5ji1GLqf/UpNd+
	 ZFmESYAYzoyackRDsaPW7YBvu4vMl3DjvQVZtDmdrqLDzRaafXXxzyacNRnWkM5HFp
	 qKgEzW2uKsT1QmtuJ8e/kD8Bw17AVZxT9Q6HZmdoiDfo+IQMoEae6qop3LHqnGOI5w
	 kwhCQ+K+6Z2HpNuRD2wFUqVtTzP/WA/ZYvOFzjpThMMmkYuMg3GbGVcvy0066ssLCl
	 SiHw3QVPD4hseu2uq1NbUAM/jGNNlga4B4909luLCwjW/vTsjQFv3GDGkxkvKMmnnB
	 WhpSkBnJSdQqN3JxUDzIA1G7dIIB5ewdtYvcN8NXDrJ7lq/ggiKxk04f9ZbRu6zTwB
	 Vx6850DdZXhe0I0wt5b3zHL9yf4kzhAntxW2frfu72Nw2B/ZAQAn7LEAKGmv/PB9L7
	 ZMPnIX/FJzr59WkjtFuWzKNKiEdsHoFnQtzghQl0vyW6yAtjMWOUpL0jmXRK0Fl3Mf
	 Kz+An0TojVRSSXmz2kdrDyqEvBPaiPQIy2N/XghholqZYFrMWwJo76g4OVmWYg6pue
	 FOo/McSD/PSrCWpvdKHA0jjY=
Received: from tuxedo.lan.heidelberg.dreschner.net (p5dc2d0f4.dip0.t-ipconnect.de [93.194.208.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by server-g12.dreschner.net (Postfix) with ESMTPSA id BAC2F5F90B;
	Thu, 24 Dec 2026 10:44:17 +0100 (CET)
From: David Dreschner <kernel-2026@dreschner.net>
To: dlemoal@kernel.org,
	cassel@kernel.org
Cc: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org,
	linux-ide@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Dreschner <kernel-2026@dreschner.net>
Subject: [PATCH v2 1/2] scsi: core: Add scsi_device_run_queue()
Date: Thu, 24 Dec 2026 10:44:05 +0100
Message-ID: <20261224094406.3659364-2-kernel-2026@dreschner.net>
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

If an LLD refuses a command in ->queuecommand() because another device is
busy, it can happen that nothing reruns the queue when the LLD can accept
the command. It then waits for the blk-mq retry, which takes 4 to 8 ms with
HZ=250.

Add a function that LLDs can call to run the queue. scsi_run_queue_async()
does not always do that here, because a command refused in ->queuecommand()
does not set sdev->restarts. The function also clears device_blocked, which
would refuse the next two attempts by default.

The next patch uses it in libata.

Claude Code (claude-opus-5-6) wrote the patch and this changelog, and
tested it in a VM.

Signed-off-by: David Dreschner <kernel-2026@dreschner.net>
---
 drivers/scsi/scsi_lib.c    | 26 ++++++++++++++++++++++++++
 include/scsi/scsi_device.h |  1 +
 2 files changed, 27 insertions(+)

diff --git a/drivers/scsi/scsi_lib.c b/drivers/scsi/scsi_lib.c
index ab39514cc..9b00930bb 100644
--- a/drivers/scsi/scsi_lib.c
+++ b/drivers/scsi/scsi_lib.c
@@ -660,6 +660,32 @@ static void scsi_run_queue_async(struct scsi_device *sdev)
 	}
 }
 
+/**
+ * scsi_device_run_queue - run the queue of a device
+ * @sdev: device to run the queue of
+ *
+ * For LLDs that refused a command in ->queuecommand() with
+ * SCSI_MLQUEUE_DEVICE_BUSY because of another device, and can accept it now.
+ * The caller must prevent @sdev from being freed. Does not sleep.
+ */
+void scsi_device_run_queue(struct scsi_device *sdev)
+{
+	struct request_queue *q = sdev->request_queue;
+
+	/* scsi_restart_operations() runs all queues after the recovery. */
+	if (scsi_host_in_recovery(sdev->host))
+		return;
+
+	/* The reference makes blk_mq_destroy_queue() wait. */
+	if (!percpu_ref_tryget(&q->q_usage_counter))
+		return;
+	/* Otherwise, scsi_dev_queue_ready() could refuse the command. */
+	atomic_set(&sdev->device_blocked, 0);
+	blk_mq_run_hw_queues(q, true);
+	percpu_ref_put(&q->q_usage_counter);
+}
+EXPORT_SYMBOL_GPL(scsi_device_run_queue);
+
 /* Returns false when no more bytes to process, true if there are more */
 static bool scsi_end_request(struct request *req, blk_status_t error,
 		unsigned int bytes)
diff --git a/include/scsi/scsi_device.h b/include/scsi/scsi_device.h
index e6fd6bc30..7a5862cff 100644
--- a/include/scsi/scsi_device.h
+++ b/include/scsi/scsi_device.h
@@ -487,6 +487,7 @@ extern void sdev_evt_send_simple(struct scsi_device *sdev,
 			  enum scsi_device_event evt_type, gfp_t gfpflags);
 extern int scsi_device_quiesce(struct scsi_device *sdev);
 extern void scsi_device_resume(struct scsi_device *sdev);
+void scsi_device_run_queue(struct scsi_device *sdev);
 extern void scsi_target_quiesce(struct scsi_target *);
 extern void scsi_target_resume(struct scsi_target *);
 extern void scsi_scan_target(struct device *parent, unsigned int channel,
-- 
2.56.1

