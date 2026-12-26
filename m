Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272258;
	b=dTZxo5Vg+dabLM60QULFAQ2oWihAsXUwLuhZj024teAdsoPLnKwFQonzlFRYKN9Ug6Hg
	 iDEhQUrSx2fnRMzOaYuTIPLVhHgYRzkkueYwYxONprSAc0doYeguOz/Bljn4ca9xrHF57
	 zQ+PzLEJ0MJyvC67rN6/2mQ85G/p/PKl0vxM1/CYZ9R0PYBkvWxNGPG/Cx2fiEFQkZF/e
	 Cc6R+cOMlrdnPDxnyce7AlRurg68NCrSORYFJb3K4zjzMfuQ3hJgDzWo4D5/kGj9jnGwQ
	 kLZ9e/NZO89tnyIx7GifUH3rGxdi8rx9yWO5Di/KiMjxD16v8CtJ6EDeKgiCtFpqjUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=/axj+Z+qtSI2hevwpRONuOlhu3GtayeLRo0dDoOrsWU=;
	b=XgKuivg/WS8mJ7D/6gzG8UH/1GtP6pvnXdLgQLrXz18FjcuxT5FkS7NpTAWjFVfpTfVz
	 Spw+vmK0PG0clS44PFc/C60tuqqcSx2DAldi7LKelhFJfcYB1aVDU2Uj4/bPOn9mKXw5f
	 KJdEMS7bliwDJZPtYobDNzgWkTaY+ylsLY7+WtnxY4hrdcLXK7X6Ok0/fhglYcvVEjFOH
	 zztJMBDUwAPSznH93qQu+c6/rl+5o4cJWAPLV7ThTtFZGxCNTS6jsefuhpyvhpTVTXbF2
	 sdY2N/XMDR4La54+Oxek0ExewsgPdrE2Pov7f0s+ws2zFy9Z5brSCIK7ksrwHALrehg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kmXCTVMv;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1C0606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE1C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kmXCTVMv
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so5376958a12.2
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798272256; x=1798877056; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/axj+Z+qtSI2hevwpRONuOlhu3GtayeLRo0dDoOrsWU=;
        b=kmXCTVMvcnQq6jxej7r0tkQan1A1a9Ily6g3Kf7t5CWJdJbwZgUsonRVYGwP0c3Atv
         rUBeQlL0USBSI5OG6+ekXADOq15CNqV2ng9E4HJ//oYj7pNU8v45vwm3iwS/nYUjb4cQ
         HzrtEe8LKAt47RmIWXLNRmCBvL01HxDYWM26SgmUWamU+T/T1EKuvHtu8BR6TDrfzCrU
         4Mo1rvegY1Ofj2C7FELiqIOJg5TOAqRDRJ+uB7tfxw7LbepCLVDwB0Jfk6QwLKXGxd2D
         nM51Q+heIyEZztD7YB67xb+6pm10UnLJ8AInMM0hk4uJNsRPDovlF91VOo0gn+Q1LzJc
         F+aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272256; x=1798877056;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/axj+Z+qtSI2hevwpRONuOlhu3GtayeLRo0dDoOrsWU=;
        b=2IjIt0l2LyMKJdzDQgsKewD968ypvziCuk8sNPGHIY0Ooa2Zph+vfgB2VrnJudrNsR
         u+/Ap3RwdRQU9YoO535PDnCev2WYBN+xRrN2HT5tywkRIsRJg42M7Bb8tZohmECXsrDI
         mdng3ib1kYJPcWIxnWVWjnH5P/fP6tX/DwBuz/g55Yju7H3A30G6y5oJv106hck6FqiH
         x25D85G0TTpzPTR9mSeWVLcj1F4BR4Zv6sglQz6jo3ze9OfnJgLq7MgnWcIXzh8c+s+l
         eSkqyeE029X+m2hiX9SlpMqSSGAGId66rqILBUcBudssg74/m17OLOV6ZGJ0gaWGLbGR
         cttg==
X-Gm-Message-State: AB4q+uGKJnE/aBoFsclL164MZ2BgRXeqgrELP+EL/EGE/O7CF2N6ixIs
	5C08qJouag5bdjfcnj6WgAJo5gBGGM/+aXXT+TLDxEZD8P+/GhU+5a3ASvmndP/uaPj5n90HHAW
	Bowgz
X-Gm-Gg: AZFdTZcyrhVeSPklC1mbT6qQlKVIKJVvPW5+81u8ch0Gc8kf0BMbx1ERtNETgbE46E2
	DoQxPVujvUo06X933IlW7mEEFpJCWXlbfizNvrpJXfyp53K5nkWbrhKIfsdlUh6svJXn5lSAwSv
	bK1Nq8ZBSfWV6lCMh3t4BUgwwHXdlPSV9w/ZJ8Ine6dB12a62SztIBEWo1U8lb6zM/8TQvda0pZ
	JVGSXdNpD8Xst6CBHX2HyLJgeK0NqVDRsj0Cfbx9YUEnn7RuWIx4mmC88oDzLujuhEUMfEyoR42
	yuihW4m/8zibvAoQqnDjidl50+ZCh2VPyNN69lNAwSYKTos30LjYf9AHS2K8Rygrg7cXvGBPzCn
	A2AunfFZozzo7BEIZGH3GANL4oRNwYf6yhfKz+f2oQMn2JmrDnwD85svTQQLM/nxaG5C2qcS6ik
	uQ0kwl3m4Bf8niCVqfVfBxqmav1VNXLVU7sgZb2JQl8XysGcUABY0DOKNakQjIIHlF0OT3o2lPz
	TYva4z37xMCK8IwGrPolXlSJ+8RP7GGveu1VGtSB6fKVnTxI66uluY3FB/sNfyw3pzl6Q8NMAul
	78n9e9IiiKtQ1YIYA+gjYUnAH+b9gFFci+t1CgucJTORM+VV/lg3NazI8dxzQagcVuAq2mUNgjN
	WTcNBhzLqyPrrLwqFYO6zavVd1vlT6CCAY80LobI=
X-Received: by 2002:a05:6402:50cf:b0:6d4:4299:abc9 with SMTP id 4fb4d7f45d1cf-6d44299adadmr6111797a12.42.1798272256271;
        Sat, 26 Dec 2026 00:04:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm4175178a12.4.2026.12.26.00.04.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:04:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 0/4] scsi: ufs: core: fix four concurrency, clock, and MCQ
 abort bugs
Date: Sat, 26 Dec 2026 08:04:10 +0000
Message-Id: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAPt0L2sC/yXMwQqDMBCE4VeRPbuQxKC0ryIeapzY7UElW6Ugv
 ruxHj+Gf3ZSJIHSs9gpYROVecqwZUHh/ZpGsAzZ5IyrrXMV957XqBzmBI7yg/LDR2/QDNbEhnK
 3JPyHnLXdbV37D8L3OqLjOAF71G5wdQAAAA==
X-Change-ID: 20261223-b4-ufs-core-fixes-94f40e7d10f7
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>, 
 Chanwoo Lee <cw9316.lee@samsung.com>, Dolev Raviv <draviv@codeaurora.org>, 
 Sahitya Tummala <quic_stummala@quicinc.com>, 
 Stanley Chu <stanley.chu@mediatek.com>, Can Guo <quic_cang@quicinc.com>, 
 "Bao D. Nguyen" <quic_nguyenb@quicinc.com>
Cc: linux-scsi@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

This series fixes four independent bugs in the UFS core and MCQ abort
paths found by code review:

- Protect hba->active_uic_cmd assignment with host_lock to eliminate a
  data race with interrupt and clock-gating readers.
- Hold clocks across ufshcd_eh_device_reset_handler() to prevent
  unclocked MMIO when clearing pending commands on clock-gating hosts.
- Handle ufshcd_mcq_sq_stop() timeouts in ufshcd_mcq_sqe_search() and
  ufshcd_mcq_sq_cleanup() by restarting the queue to clear SQ_STOP and
  propagating the error to ufshcd_mcq_abort().
- Include the submitted UPIU initiator ID in REG_SQCTI so MCQ cleanup
  matches raw BSG and Advanced RPMB requests with a non-zero IID.

Prerequisites:
- None (based on next-20261221). The Tensor G5 (Laguna) UFS series is
  stacked on this series to avoid merge conflicts in
  ufshcd_dispatch_uic_cmd() and ufshcd_mcq_sqe_search() and to reuse
  lrbp->iid for UFSHCD_QUIRK_SET_IID_TO_ONE.

Testing:
- Compile-tested with W=1, sparse-checked with C=2, verified with
  checkpatch.pl --strict, and boot-tested as the base of the Tensor G5
  UFS series on Pixel 10 (Frankel) and Pixel 10 Pro (Blazer).

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
André Draszik (4):
      scsi: ufs: core: hold host_lock for active_uic_cmd write
      scsi: ufs: core: hold clocks in device reset handler
      scsi: ufs: mcq: handle ufshcd_mcq_sq_stop() failure
      scsi: ufs: mcq: include submitted UPIU IID in REG_SQCTI

 drivers/ufs/core/ufs-mcq.c | 35 +++++++++++++++++++++--------------
 drivers/ufs/core/ufshcd.c  | 14 ++++++++++++--
 include/ufs/ufshcd.h       |  2 ++
 3 files changed, 35 insertions(+), 16 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-b4-ufs-core-fixes-94f40e7d10f7

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

