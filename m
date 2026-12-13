Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181647;
	b=KPIV/1Dq+p9nJD794eOlZ1HT8wMAmAUEXU1RGkpQusj3+ZVoyz15WiSs5oGwy+2HjSVt
	 HFAaHJiyBg/XboegmITsb+lwjhfZZNfC53cyXcIdgB+5PxSdBgMt3ZWz0zsdCct4GoGjM
	 Qh1RdmtYLvwaaAtMOXEtMhG4B4wn0EzXtKRayon/Vl2itzotUTFvxULx/q1ePO5cKLJ+l
	 hniku1GZ4SM5//i2M22c+jwPoGy4+0k8VU3uLb4Lk7g4NwLSfN2ADpjGXfOpGAfbfA4IF
	 WmdeLCK8Y8wxuNRh0SsuJFCRCQ+rhzY0Wy9MLkfDo0JkHaoYgNKs2dvWYHarPjFh14A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NVFhbsArubBqYyL1Zq4a/CDxpgVnU1iQ4Nu0+QThyjU=;
	b=OFYspOaN2XSnHsX4OtuJy+djlh4VqwfsGqV5KGAwvOa7C3wZifursttqNdLY4Sd+vjKJ
	 28pMYZxwyu6N6P058tRnL32+Bjnrxe80O+0WKkgGy1D/o65nkeeZrvfY+2t8yBC1S4T+A
	 Bb0ia/hlik1YnFrWTDSlgTs7q3GjpF0w5JRpXydMYfLYqDeAxquw2vgve4O7Si8hiGCq/
	 Ae+tvKO/RIZapFBcRllBbtIGL1CuYbJpTYmlLrpXnBIvu4QpVijzXOMTUSwIq8jc3NHFu
	 ZHvtKKTm3++4eYXAkliY3ldqhSfjhX9/hV2tTigzIRx5dzTXyjE67aW9NKf6AUV5oew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMdLK4wI;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B87606A327
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 17:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B87606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMdLK4wI
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3874cf7625cso2759220eec.0
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 09:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181646; x=1797786446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NVFhbsArubBqYyL1Zq4a/CDxpgVnU1iQ4Nu0+QThyjU=;
        b=HMdLK4wIJTwjLUtCLZhqsVKmQoSfWPF6xgdwCwdfOq/nOYqAyC6bSyaLARYqeeR9zX
         tOCaUM7Xti1hyFuWOnGwxqZkYHrA/JW6mUfRIY3dBvW33y4VE4kL+HI5EdQHM5NUUqRu
         Yhm3Wa0X3dQmj1OrtXNXYRy6qKvrijjLKUW6RvEwf1cIRb78HzBuRvSFKAYZOu/inzc7
         E/gYTVDjd7zmKqdu3cgJqXQYgCGCJcji6JIyX1zJQSXvQLzuI53KB8sdNVRhZh2kAf/g
         ioQrLtJhYYGBbBLgWcplgz1Lh5CONpY7rponuYcDjsZTnv5Gc2mg1zPo01yDpIoHL2Ie
         TiqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181646; x=1797786446;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NVFhbsArubBqYyL1Zq4a/CDxpgVnU1iQ4Nu0+QThyjU=;
        b=w9E324r0EYFbrnz5afVcNqZf595v8rVP5hHdfpTGUenO0ABgygXggqBXjRPpBaUbdH
         acXqKkJQO0+OMFnX7M2I8Rj2mP9spdJjdNtID7zEcI3Lb3qs/W7WxtfK3YhhSz6yGJ87
         UDXn3riv/eSKP1kEJG2XDH/S58u7NhXWPlzhyLoiRAf4X9j2su2Fq+F0OvZ8kHX9U/dS
         1Jh7AzHJ+U2O2cckmtplcjRV173JUjFgcK+G72QGuxEbqSWiJqFNmVb+RNcUEeYqX60M
         326vWsx+duzm8nOpJFNGFVsop+gT/UjIJg3yWDbjZjzn98C/egx/ahMhKHxoLueNZEm8
         OtpA==
X-Forwarded-Encrypted: i=1; AL+hErEyrJXJ3WRtTHbvMH6z3AQlLbVZq+zFHcu4BBpiI8uwhLLoWGPLpeWkwPgQUdc3OgsWc5ZVZ0e9l9ID@vger.kernel.org
X-Gm-Message-State: AB4q+uFlpSrE4ixLzumbDUXQObdm7zBvBgPQBti7ftRMn/UvOsAkygoE
	BICPcobwUjYSVOPyx0GNY154lhLg6fNgI5rQsqCaxQq7rObPDglPD4vR
X-Gm-Gg: AZFdTZfAE2Ri0PDknc8YE1gJLLOfwDzIZiYfEkOYI/4Ujgp593aWESRS7mAZinNq2zJ
	cAntVB9LkEi9eKAdzr2PUN7DOW+Wj//zkcTnA7O7rrY71sJqkYir58QqgsXOeppYxk09+6YB8aj
	hzitKaEwLzhTQU4UcLQnKz7HwgNWOOtu4Zu0ClClJ9eZYPRzg8j0qgmC4qYclJOt43LTXqrK43G
	24q/VdLPYMSYPe6DO1edxM2T4l34phJ4Xkk7O/7m5TH8WPHKcKIZIvvXh8xIzqyAfWQo3QmxjW6
	Xc7psOV5QkfTch98uJ2Y8yP7rLDHX0djSe/G+r09cvg4VN5HLn7oAQjfM1iNztvvJYM95xJH0ne
	ZyRylrqy4LWbKE2ldPUyxPeOSK7OoVRkhmRPtDaj9H3nViyfye/e7CWaXQZdrBr7G3I9If/l1hB
	njN8NhgfLzeURwEZb3LA40s/jfWaD6Y1x10GBfPgfAe4a6we/lBBitPHiMlqKX/xodV9fm8pqzX
	H3F1Z4TMgDezpZFUZ9h2OsgdHl04X6RpspyLJBtRrxjXrv4dhgctgHUbFCy7WasRQuNkvSk/AP5
	aWh61dgPwi7ko6I/625QzRbMIaYsmpcqiSgfH/xeGTUC9LVw9IoCS3MfCAqKUswbOu2Up9XvCes
	81RPLwS1CpT94V0YE
X-Received: by 2002:a05:7300:231c:b0:385:3595:5e87 with SMTP id 5a478bee46e88-389fc944554mr4616997eec.16.1797181645652;
        Sun, 13 Dec 2026 09:07:25 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm21710272eec.3.2026.12.13.09.07.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:07:25 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>, "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Subject: [PATCH 0/2] scsi: elx: efct: Fix point-to-point login and short Data-In
Date: Sun, 13 Dec 2026 14:07:22 -0300
Message-ID: <2e2c18bf-6600-487c-a96e-f592340d3af1@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two efct target fixes found while exporting an mhVTL tape library over
FC with direct-cabled (point-to-point) links. Both reproduce on
hardware: an LPe31004 (efct, target) cabled to an LPe16002 (lpfc,
initiator) and to a QLE2662.

1/2: efct compares the peer's WWNN with its own WWPN when deciding who
     sends PLOGI on a point-to-point link. When the peer's WWPN is
     lower than efct's but its WWNN is higher, each side waits for the
     other and no session ever forms.

2/2: Data-In passes the count of mapped segments instead of the SGEs
     it filled. A short Data-In can fail when its final phase leaves
     mapped entries unused; seen with READ ELEMENT STATUS and
     PERSISTENT RESERVE IN, which fail with 08/00.

A separate, untested concern found by reading: efct_lio_write_pending()
sets seg_cnt from t_data_nents but advances cur_seg over seg_map_cnt.
If DMA mapping merges entries, cur_seg may never reach seg_cnt, so the
last write phase would not be marked EFCT_SCSI_LAST_DATAPHASE and
efct_lio_datamove_done() could call write_pending() again with nothing
left to send. I could not trigger a merge on my systems, so I have not
confirmed the failure or tested a fix.

Ciro Iriarte (2):
  scsi: elx: libefc: Compare WWPNs when picking the point-to-point
    winner
  scsi: elx: efct: Pass the filled SGE count for Data-In

 drivers/scsi/elx/efct/efct_lio.c     | 2 +-
 drivers/scsi/elx/libefc/efc_fabric.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

-- 
2.55.0

