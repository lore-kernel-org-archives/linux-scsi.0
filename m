Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316818;
	b=zjYEYq/VKXfevUzexkczYgatlY+/wD4RbICEe8oGjr+1BDF4hBw3mm4iYorOc2N1nRFM
	 HIhrmZu0iLQfrQcLz/RkZ2QPSqrfxnQo5fjYaJldvWlXJcHkcUyoij+czPCbSmH4jjt9p
	 bw/14R+J8GndMJlz4vVRlahLUY9f0j1AfNz+gGVn1kQYKqSmqJcDSaLWnlmOo5LxX3cQZ
	 WJnfyXXUu4yiZgmwNkcz4tuS/ulJDGbTJTfLxkxZgUfprangkE40+UyBVblKF9tXcht1K
	 GE1O/nYDdJh81qnrGT5zne3WmbOZAoHSi9MqpDtS6H+Pt9IcBXbdKMsIAZ82em2ZaYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316818;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=RuLM34orFIsKEnLnGz9SHDDFZRSFVj2qdXcbGDvxYhI=;
	b=i4tniTS+nvCb2BrQenO4ePQ++eeYFTeehT7mrY2CPmUDb1sJWvxSIgJfZezsnZxaqkGv
	 e5cJ6nL/fH9CnxauoCVMRfjbzaWmXW7/2DpRsLPWb+ZfN5pPzf3V5jYnyAUEwHIlBTC5Q
	 KYyY+CT3WEDQY7Xp+LV+cLxMwQCMtnhAAmykViYA/1B/brgwd1L3OjLuxsrG3zTuZoLQl
	 54RSgu9OQCD65LzbAYHOfqzS/820mPqbQP07R3wmYsn/KTipbsDkNYMc0Xc+ecnYWXJjP
	 FqS0rX+fRxTuKtz4e0jn+nPsD3LlUgndByD6rP5gYNh8/VZG9WxUAZLbJNMaZ/LsFrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E8kPyGMe;
	arc=none smtp.remote-ip=95.215.58.232
Received: from mta1.migadu.com (out-232.mta1.migadu.com [95.215.58.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47F4606A322
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 06:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C47F4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E8kPyGMe
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dB3PR529Yjahd17dIsw+4H8VrDrLVpzVDw8hyc3GMnM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797316815; v=1; x=1797921615;
 b=E8kPyGMeKg0kFgK4q69UM15kj6fm7Xk5vaZ4hBcY0PuPhbB0t06AXOMRCIf6dPuDCbuYq1zV
 5huahUUkrZRJo297idb/BXpiHzaPwlPAp+9r5rFtud8Q7Ew0L1PR4s8wkqKjnWJE4Sc4ModiASk
 UQWk4EVaU4Ok7c4ju/9Yj2Z0=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 855bfc225324727a;
	Tue, 15 Dec 2026 06:40:14 +0000
X-Mizu-Trace-ID: 855bfc225324727a
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH v2 0/2] scsi: avoid an RCU barrier on every SCSI host
 release
Date: Tue, 15 Dec 2026 01:40:02 -0500
Message-Id: <20261215-feat-scsi-host-release-barrier-v2-0-4e18ee0470aa@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAMLgIGsC/42NQQ6CMBAAv0L27BraIrGe/IfhUOgimxAwu9hgC
 H+38gKPM4eZDZSESeFWbCCUWHmeMthTAd0Qpichx8xgS1sbayrsKSyonTIOsy4oNFJQwjZI7gh
 GU9fek2mjKyFHXkI9r8fg0WQeWJdZPscvmZ/9O50Mllg5H9ylc1fv+/vI03s9R0rQ7Pv+Bexa6
 ovMAAAA
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

Releasing a SCSI host waits for an RCU barrier, even though only hosts
that ran error handling have a callback to wait for. This makes every
host removal slower, for example an iSCSI logout or a virtio-scsi
unplug.

Patch 1 makes scsi_debug free its error injection entries with
kfree_rcu(), so that its module exit no longer relies on the host
release barrier. Patch 2 calls rcu_barrier() only for hosts that queued
an error handling callback.

Removing one scsi_debug host gets 31% faster and removing sixteen
hosts in one write 33% faster.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V1 -> V2:
- Free the scsi_debug error injection entries with kfree_rcu() instead
  of adding rcu_barrier() to scsi_debug_exit() (Sashiko review)

v1: https://lore.kernel.org/r/20261214-feat-scsi-host-release-barrier-v1-0-439a35c3899f@linux.dev

---
Qiliang Yuan (2):
      scsi: scsi_debug: free error injection entries with kfree_rcu()
      scsi: core: skip rcu_barrier() for hosts that never ran error handling

 drivers/scsi/hosts.c      |  3 ++-
 drivers/scsi/scsi_debug.c | 14 +++-----------
 drivers/scsi/scsi_error.c |  1 +
 include/scsi/scsi_host.h  |  3 +++
 4 files changed, 9 insertions(+), 12 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-scsi-host-release-barrier-d16699e1bd30

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

