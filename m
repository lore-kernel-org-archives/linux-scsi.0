Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386350;
	b=TlLMY9J6jxslXZ2pU6Eol3mRL3mdRzTrNPovwLs328herhRmLsCgP8pj1Z3EF/xZAwZr
	 +psF/nHIxaJOc7/qc8DYxlmjB4mpBhVhJ7dPAUTPlzo9h4lNP8oX+4JCvLorfFwvruMc5
	 k1bFxqwNKF0NO5rDxHyJ05avRlAdyhYblLPCcnmWHYJpbWCkXnC5BQS5pgwZQjGQGGL/X
	 FrNhBZhWFR8Q3EgMexiX+8JhNHtK+5MLdFNyROsZ+XESndj3bU0N2sgwJzqMY8Z9VTV3N
	 ixRVGlSi5OIthci6JCc/et142oAAVEgeOpLKWBMEJka248lAAGakphdjZEKL1Onqcqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386350;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=TmbXfo2MY8NDSp0kYsOhH25/POaoPhkEMbV+AUg63oI=;
	b=JkgVYMf1q5Y4fl6vwBwFFzYI6q73yWEcCt27JLtZASYj5moNbkEL2NQGcK/wk0ZZwZVp
	 Seq2mz9fH1Qw5sY10ILwDBTHaGKdmkubO7Se6231V3q+Gi62QuBHa0Co6G4eKievbWVDT
	 nQaYaqDfwu847zLSd4IEKKA8svdTrAxjTZQ1mWmnLYKkv5zFt39v3Ci0HzI15Dl7A4pb4
	 IdpctUhfcxlJZhyqJbuDkpE+b3nX6jKjxii5YfOhgrCqNTcsdEGzPK/yQ/YghiXtQQ1Og
	 mLcg7et1BfOnYoqwGRg3c2wz3NueX/nVMZsHAPkGMhRhKV6dzvJ3uco2PFFvx9Yr1dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HkJQWPY9;
	arc=none smtp.remote-ip=91.218.175.80
Received: from mta0.migadu.com (out-80.mta0.migadu.com [91.218.175.80])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82674606A31F
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 01:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82674606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HkJQWPY9
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=r3TYCYPPhYipDXeTe+cgHEs152PxSkxG6QWcYUeXEVI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797386347; v=1; x=1797991147;
 b=HkJQWPY9enZRx19/yJsnMnO/B5TLtwxKrj9km6n9+HND3DdHyh4/r8goUJOg1c9ty+qGwZhV
 6XMo2ZR36CCw+dveemcslQDQ1VOmyfDRlNBKKF1c71vi+VYiaYyOAljZWW0YoGSsn0BCOBVgOxE
 QFKTdNkgeNLI+3KHZK3tQQVE=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0f2264cd2c8e79cc;
	Wed, 16 Dec 2026 01:59:06 +0000
X-Mizu-Trace-ID: 0f2264cd2c8e79cc
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 15 Dec 2026 20:58:48 -0500
Subject: [PATCH v3 2/2] scsi: core: skip rcu_barrier() for hosts that never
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
Message-Id: <20261215-feat-scsi-host-release-barrier-v3-2-f25d7211b71e@linux.dev>
References: <20261215-feat-scsi-host-release-barrier-v3-0-f25d7211b71e@linux.dev>
In-Reply-To: <20261215-feat-scsi-host-release-barrier-v3-0-f25d7211b71e@linux.dev>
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
 drivers/scsi/hosts.c      | 5 +++--
 drivers/scsi/scsi_error.c | 1 +
 include/scsi/scsi_host.h  | 3 +++
 3 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/hosts.c b/drivers/scsi/hosts.c
index e8361ba655644..04442e7bb6c27 100644
--- a/drivers/scsi/hosts.c
+++ b/drivers/scsi/hosts.c
@@ -355,8 +355,9 @@ static void scsi_host_dev_release(struct device *dev)
 	enum scsi_host_state state = scsi_get_host_state(shost);
 	struct device *parent = dev->parent;
 
-	/* Wait for functions invoked through call_rcu(&scmd->rcu, ...) */
-	rcu_barrier();
+	/* Wait for functions invoked through call_rcu_hurry(&scmd->rcu, ...) */
+	if (context_unsafe(shost->eh_rcu_queued))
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
index daaf1247673ff..71056336aa5c3 100644
--- a/include/scsi/scsi_host.h
+++ b/include/scsi/scsi_host.h
@@ -667,6 +667,9 @@ struct Scsi_Host {
 	/* Don't resume host in EH */
 	bool eh_noresume;
 
+	/* scsi_eh_scmd_add() queued an RCU callback */
+	bool eh_rcu_queued __guarded_by(host_lock);
+
 	unsigned active_mode:2;
 
 	/*

-- 
2.43.0

