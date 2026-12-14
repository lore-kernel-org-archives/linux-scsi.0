Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230337;
	b=ca/2x44/JY08PIdfcj3bqZDt+WbCJ5Iu7jtol12VzNcK5ZKcLBwI9VHh1bzso2pmHcLs
	 /CLgxOaxldpmMKeY67Ik6kIitsVT3Klz0rAsTZvfjpVYiBuflUdyQo4s/sOpEkd5lWsTc
	 Zif6Uoor9PSjveqMK9yQmp0tfErHOe4wXf/il2XKADWbgEcmRPEFpCsEGzXyLn5jZXTEp
	 tIA3DNA0MhR36uygBR6LnYILJgeUIrLaljIGcws0fSwNkDVecVWo8Eb13uU/W15wKjd3q
	 pB7P6qHTQXXsE2MXkD6V0P6XnmmiFUyCri3FkfzVcYIHhdmj23qUyegLEv5zsw9XJJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230337;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Sv3kAoV81F55wv/Zbz240d3SrfSgsm47YrTR+lymOKo=;
	b=tp2wo8v6JOrFVGfU3q6F5H3qGw8DaiX4u4zewW3KeyvrVFhsLbh3/8UTWpVuUrMjqURF
	 wfXQOpyaCTh/EwEb1HedloRFfdTYzSsbuRNWqnMJGqwXeSKkOS5GwscBf4HEEmZIY0AYC
	 MxNOX+uHAV4xzeo9CODU/Fygv+zM9wiM6Spq5aC7R4jfQQPdgGddXWisiKSwsxkGcuwwU
	 f9N0Ke8vRr7+sv+jK8iFd4PUq1iH+NBro3q8ccYKcGrpR1e87F2Akcsub4uqjffYQpWqB
	 lF9S2K7xyzozX6QN2dUDH3PunCA2ggG/sQfSqNMw2iYWKX92Jwk7Q1nLYK+meO0dMuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NupxTQfx;
	arc=none smtp.remote-ip=95.215.58.149
Received: from mta1.migadu.com (out-149.mta1.migadu.com [95.215.58.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6224F606A329
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 06:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6224F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NupxTQfx
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dIqgi5s4XQ6WVHJfIx3VI8GeSP5FA0PpSWCkJmucp+I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797230333; v=1; x=1797835133;
 b=NupxTQfx1oKxK8ZSuorhU3y2pV1Jj38/tne6q0B3exR3B2aPK/X9MVaE/XxA8YHQsWTvercF
 etD8veKar8+aAK4+8rNJQPFodCl3APnrS/XWrovoJHCYePY4LcR0GuBH32aPUVvUIdoWiE3GXvP
 0t12ZbrvqAgZlbFSEBdg2QcU=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2a752cb564d841be;
	Mon, 14 Dec 2026 06:38:53 +0000
X-Mizu-Trace-ID: 2a752cb564d841be
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 01:38:37 -0500
Subject: [PATCH 2/2] scsi: core: skip rcu_barrier() for hosts that never
 ran error handling
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-feat-scsi-host-release-barrier-v1-2-439a35c3899f@linux.dev>
References: <20261214-feat-scsi-host-release-barrier-v1-0-439a35c3899f@linux.dev>
In-Reply-To: <20261214-feat-scsi-host-release-barrier-v1-0-439a35c3899f@linux.dev>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

scsi_eh_scmd_add() bumps host_failed from an RCU callback, and
scsi_host_dev_release() calls rcu_barrier() so that no such callback
still runs when the host is freed.

The barrier runs for every host, although only hosts that had a
command go through error handling have queued a callback. It costs
an RCU grace period in the context that drops the last reference,
such as an iSCSI logout, a virtio-scsi or USB storage unplug, or
scsi_debug add_host writes.

Record in scsi_eh_scmd_add() that a callback was queued and call
rcu_barrier() only for such hosts.

Removing scsi_debug hosts by writing a negative count to add_host (40
single-host and 5 sixteen-host removals per round) on a 32 vCPU VM,
three rounds alternating both kernels, wall time per write (median of
the round means, min-max in parentheses):

  hosts per write  before (ms)          after (ms)           change
                1   48.4 (46.6-51.7)    33.2 (33.1-33.9)      -31%
               16  581.7 (467.8-595.1)  389.6 (386.7-423.2)   -33%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 drivers/scsi/hosts.c      | 3 ++-
 drivers/scsi/scsi_error.c | 1 +
 include/scsi/scsi_host.h  | 3 +++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/hosts.c b/drivers/scsi/hosts.c
index e8361ba655644..9a8ecdf446079 100644
--- a/drivers/scsi/hosts.c
+++ b/drivers/scsi/hosts.c
@@ -356,7 +356,8 @@ static void scsi_host_dev_release(struct device *dev)
 	struct device *parent = dev->parent;
 
 	/* Wait for functions invoked through call_rcu(&scmd->rcu, ...) */
-	rcu_barrier();
+	if (shost->eh_rcu_queued)
+		rcu_barrier();
 
 	cancel_work_sync(&shost->eh_work);
 	if (shost->tmf_work_q)
diff --git a/drivers/scsi/scsi_error.c b/drivers/scsi/scsi_error.c
index 5fc78210f0fa8..02c11d4e16aaf 100644
--- a/drivers/scsi/scsi_error.c
+++ b/drivers/scsi/scsi_error.c
@@ -342,6 +342,7 @@ void scsi_eh_scmd_add(struct scsi_cmnd *scmd)
 
 	scsi_eh_reset(scmd);
 	list_add_tail(&scmd->eh_entry, &shost->eh_cmd_q);
+	shost->eh_rcu_queued = true;
 	spin_unlock_irqrestore(&shost->host_lock, flags);
 	/*
 	 * Ensure that all tasks observe the host state change before the
diff --git a/include/scsi/scsi_host.h b/include/scsi/scsi_host.h
index daaf1247673ff..648874f90c6ba 100644
--- a/include/scsi/scsi_host.h
+++ b/include/scsi/scsi_host.h
@@ -667,6 +667,9 @@ struct Scsi_Host {
 	/* Don't resume host in EH */
 	bool eh_noresume;
 
+	/* scsi_eh_scmd_add() queued an RCU callback, protected by host_lock */
+	bool eh_rcu_queued;
+
 	unsigned active_mode:2;
 
 	/*

-- 
2.43.0

