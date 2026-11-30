Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030874;
	b=AublqpqrbIL9AJKG3Xg3z0FrZ59Fw/01AMKHrVQplmwG6kw1br8JclX2+WO0oV9AMDEx
	 tcHDj+cT592RaLH9w86QELxUB2LnIAUKzwfQIUbotofHCHgZfkS/1xC6soUhNVSgPeW+8
	 8AoPNDFYEo4oV+BnRCWWPIg3o0msA9Sr/Udwk8GttOQ9Y3hEPrJoBsatu/fPosne1Jt4a
	 Pt3m2MuoYVwc/Q7nGrt0QoUOVeZG0EdvZMAPOMxAqXEdVA+PnTyaCwSvpmpYpzWTpACkr
	 3OW9y6g8FEdwivN8WZKzV4edaN4Fa8ILHYgiil1tugzPC/0x998HJOMAWVN1pauWatw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=geXK8Gy7hjAVGNCvZIhquGkomN5djzEM6EhdRVSjs8Q=;
	b=40fu+kTdlYblaJt1fh/vhNNYqf8KI+7l4Mis6ii1iT8gsjRdYWylzJSJ78J7L6ty8Nm9
	 oyDmc/cdgbYVvwzW6bZq7r/zeSL86Ti3baWbMjSIqUVfjzjQBsjPBRFjoQkpcJnhoINDK
	 aDQPR/gUR6TGnusl9kE7b7PRK+eEKci0FpuJNs12tm/Kp2GStTb9YSThSJYOJ+Pe7H0uB
	 rX+hss1V8XZTooS4KEUZyTN9P9GIcp1Cy1naUSBCQmfxyR9wuN/wbULK21P0PI2k+yaSM
	 ls/gTay/7aNlO04Ckqtj/PYvYM5AosBZAzvGt9cy/1GbDpS8BUjLtN9DQOfBtdoOllg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G32CTR1F;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B2D606A320
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 09:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B2D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G32CTR1F
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b4ab53a966so1334122a91.0
        for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 01:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796030874; x=1796635674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=geXK8Gy7hjAVGNCvZIhquGkomN5djzEM6EhdRVSjs8Q=;
        b=G32CTR1Fg9B5/fsECleiwvYyqubd+hlC/sme+hbkVXvp7809nP5UTo4YvLqzhFHYou
         2X4WJbBNlRir2ja6S/GCDAH0KRyuPSXRu8fRpypDHVtAXR1o2gdZKfwocHgbz8auDuOi
         ik3KBx55k/bxH86hU6zbn0XIctvJnZKoGR/N1V3l0wBZ9kUBnUSub1EOAy9rBymFXJEP
         lq/fQzn2bZNU9asmVoqpazEa+xTVUuM58nZwqrcMlTlpT7duDLZWCfjCsIMzowSFPPPs
         7wPyZRxG6rUg1pJX5uAdV6xNWpv/jD5PM+0M74BWOoeA9MKyqxgoJm3AbhgUDwYzC2gM
         /6uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030874; x=1796635674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=geXK8Gy7hjAVGNCvZIhquGkomN5djzEM6EhdRVSjs8Q=;
        b=CpZkenkLNaYoe4we5wShtkzY9f+/8vobR2QGhYyROBNj83BMI6j6oY2mblTUClk+sw
         X4b15MDWX01x8cChJhpGJA5asKro4bkj3YzLCBEBsNpv8OhwLASKH51Luw39qIpzT5Py
         OCjY7QQs9TLVjPcltR/Z6IgpSlkw37BGCvAmNaofkE0GeGrh9QiSU6e6UysKq1sSdGeb
         ++MKpObWh3puyE6iN4OSwW+ogelgHrtMUzPUqBiQKWiwvgT8WBdyOtc1H409gratjWiP
         qDLty4XYlSEH5hVY7LR/tAA6uAWhZxvqjhWA1MsJ8JFhbGCWX1xGt6oMm9b6PUheHoWF
         712w==
X-Gm-Message-State: APuU4Z8OpXQ52WoIJali+oWbRBj45MZwuiyeK135oriO5Wj+0Jr/JHKw
	bu+PkZkbLZpJEfGz81/VHjhHsTfNtYiQwIsi7M6N5AFR3z2gQS8Ya5R1
X-Gm-Gg: AZFdTZd45cJcnaYSS70iNtjW/RNZ+M19YAZO9w4g9+V5wgxHg+zj/9WtaAJp3k5UNeH
	2uKd6EmmFqXtgWPoYpUng2e8BQPFOp5mNbQSP0HX0dYLYr3dBfEmENTJXbApdm58ZUiuCz39l2r
	vT+YuS+R2bwz/Zc9KJUGP6v2rwb1IDqrxY6oGpTUuaxL8caxxWQ1Afddrj9DmN5P2ASOMJFXkgr
	X0IbZGiQAMv86EOF61gNdgAr/pneD2CzYjfS1716KCTxnv9D8THC2ZiI6Vwc7BDNMO5fRQu5JkX
	PA/CFxDGQPkwI/NX6LnaacBwLykuhy0V67KJ+pXcuDpOli0Y+WF9MXsncSC96YfumXfZZo/7ecD
	Re6ODXGss7a2ODKeN2xH2UB6Wr7rtxAQ+RZk/IVtFDHEyKNsALoOPS4nvlqdzZ1/ecjVDnvkjnB
	mjaLu7nIE6LaVwGH4owTnobMM7r1Pcd5XT8WsptmjbxlRDPvQjKfHmbSWW72EFopLDqQhDI5irA
	WG8mZ8/wXXMXQheIvkJ/qlvVIlg2jZ9HAwmCXd4/71mdqTadNtgBY5LzsCgQNcH2XTRuTs3sg93
	M182P+sW6LbFFgKtJsPyU+dKOBft3IpIzU3g0hcz
X-Received: by 2002:a17:90b:2e47:b0:3a6:e61f:749d with SMTP id 98e67ed59e1d1-3b41c7d65c2mr52964557a91.1.1796030873643;
        Mon, 30 Nov 2026 01:27:53 -0800 (PST)
Received: from gmail.com ([36.112.185.199])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm35970480a91.10.2026.11.30.01.27.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:27:53 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: Adaptec OEM Raid Solutions <aacraid@microsemi.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com,
	ziyuzhang201@gmail.com
Subject: [RFC PATCH] scsi: aacraid: Fix reset_host deadlock behind a pending ioctl
Date: Mon, 30 Nov 2026 17:27:42 +0800
Message-Id: <20261130092742.61003-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

aac_do_ioctl() holds ioctl_mutex for the whole command.  FSACTL_SENDFIB,
FSACTL_SEND_LARGE_FIB and FSACTL_SEND_RAW_SRB hand a FIB to the adapter
with wait=1 and sleep on fib->event_wait without a timeout.  When the
firmware stops answering, the only thing that can complete that wait is
the FIB flush in _aac_reset_adapter(), which completes every FIB that
expects a response or carries FIB_CONTEXT_FLAG_WAIT.

A reset through the reset_host sysfs attribute calls aac_reset_adapter()
with forced 0 or 1.  It sets in_reset, blocks the host and calls
aac_send_shutdown(), which takes ioctl_mutex to set adapter_shutdown.
The reset then waits for the ioctl, and the ioctl waits for the reset to
reach the flush:

  ioctl                            reset_host
  -----                            ----------
  aac_do_ioctl()
    mutex_lock(ioctl_mutex)
    aac_fib_send(..., wait=1)
      wait_for_completion_*()
                                   aac_reset_adapter()
                                     in_reset = 1
                                     scsi_host_block()
                                     aac_send_shutdown()
                                       mutex_lock(ioctl_mutex)
                                     _aac_reset_adapter() /* never */
                                       complete(&fib->event_wait)

The sysfs writer then sleeps uninterruptibly on the mutex, and the host
stays blocked with in_reset set, so I/O and SCSI EH resets stop until
the ioctl task is killed.  aac_send_shutdown() takes the mutex only
while adapter_shutdown is clear, and skips it when the adapter fails its
health check, so the hang needs firmware that still looks healthy but
has stopped answering FIBs.  That is the case a reset is meant to
recover from.

FSACTL_RESET_IOP does not hang this way: aac_send_reset_adapter() sets
adapter_shutdown, drops ioctl_mutex and calls aac_reset_adapter(), so
aac_send_shutdown() finds the flag already set and never takes the
mutex.  Do the same for the reset_host path: set the flag in
aac_reset_adapter() before aac_send_shutdown().  New ioctls are still
refused for the duration of the reset, and the ioctl that is already
inside no longer delays it.  aac_init_adapter() clears the flag once
the reset brings the adapter back, so nothing else has to; a reset that
fails before it gets that far leaves the flag set, and ioctls keep
failing with -EACCES until a reset or a resume clears it.

This only breaks the wait chain.  An ioctl that has passed the
adapter_shutdown check but not submitted its FIB yet can still reach
the adapter during the reset, and the flush wakes the pending ioctl
without settling what it may do with the FIB before the communication
area is freed two seconds later.  On an adapter in sync mode the reset
can still hang in aac_send_shutdown(): VM_CloseAll is queued behind the
FIB the firmware stopped answering on the single-FIB sync channel, and
that wait has no bound where the normal path has the three minute "time
out silently" loop.

Closing those needs a completion the waiter can tell apart from a
firmware response, a rule for when an aborted FIB returns to the pool,
and a submission gate that exempts the reset itself.  That is not a
small change and is left out here on purpose.

Fixes: fbd185986eba ("aacraid: Fix AIF triggered IOP_RESET")
Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/scsi/aacraid/commsup.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/aacraid/commsup.c b/drivers/scsi/aacraid/commsup.c
index 0dba44064..9faf883f1 100644
--- a/drivers/scsi/aacraid/commsup.c
+++ b/drivers/scsi/aacraid/commsup.c
@@ -1644,9 +1644,17 @@ int aac_reset_adapter(struct aac_dev *aac, int forced, u8 reset_type)
 	 */
 	scsi_host_block(host);
 
-	/* Quiesce build, flush cache, write through mode */
-	if (forced < 2)
+	/*
+	 * Quiesce build, flush cache, write through mode.  An ioctl may be
+	 * holding ioctl_mutex while it waits for a FIB that only
+	 * _aac_reset_adapter() completes, so publish the shutdown flag here
+	 * instead of letting aac_send_shutdown() take the mutex, the same
+	 * way FSACTL_RESET_IOP does.
+	 */
+	if (forced < 2) {
+		aac->adapter_shutdown = 1;
 		aac_send_shutdown(aac);
+	}
 	spin_lock_irqsave(&host->host_lock, flagv);
 	bled = forced ? forced :
 			(aac_check_reset != 0 && aac_check_reset != 1);
-- 
2.34.1

