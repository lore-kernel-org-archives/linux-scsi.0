Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605350;
	b=PMa0FkNsKRUIA9A0oCsof+7EgIU4dCgcULgmuJqahU2fS7t9grl0+zlMH55Ng13KBIYB
	 kiPN9eAgk+brEFPQb6WjYqi4bLEY+/oPjJIAwSQJ2k9fM72IRuiGLIsEwpAAlyXDXjbQi
	 PUFwXOQIt9I/Ik8OGh9TKgNFHYhNWpmnspN7TJoGbTEqUvD6jAYV7nLDMbCnyjoHQW36Y
	 iO7EVdqGXzfQ17ZbytUwEVjrokF/yVdA4x38bAUBGlFwMyIgjpmgLQJzeAJ84rno4H3gc
	 9F86peZ9Imxof6DKWwjxcC08e1/atja8uC12h+ujHC0ETPTPkkT4GgxL3/dbB7hB7tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wWrkM4o6G0ofscaBZG2maVUIxlxYJianJ0+XhvenBKU=;
	b=UFT+FKPiNPTi68mddNIJjePvsMWhtxvPdz2ZoglFbDBuoCcuJILFJ2pJNV/OOKoS8/+c
	 M0CElOVOwkqjLV1pQPRVQzZQj9wWhzrXoyndPAVSj7eELGjdfgYOTBEz0uq8+4ZmmLVoe
	 sD2uJEXYapr+a7CDU1CmBDmrixOBfc7hM8kqhIIV4Mg+qdyXkYskNaMhmZb7Z4RzFhe2O
	 Hag7HWJ7q+l7oE4RMa0DpcmReXCN8l852rfr1mzzT7LWzCCg23YIrEoExrKnfmZHFpUZE
	 og6Tg20BOQKNPL3EgJCrVDoBgWFTB6eYgf2hecFPFY5Sx8cJHArvW9G9C3dppbprdEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ThRq44PG;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81CB606A32D
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 14:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81CB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ThRq44PG
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so464516a91.0
        for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 06:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797605349; x=1798210149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wWrkM4o6G0ofscaBZG2maVUIxlxYJianJ0+XhvenBKU=;
        b=ThRq44PGE1zA4E+LsYfUAYCQMtpfv2CG0i4rVcKTVmreFJX4k1RDnsWLRtq/dYlMfY
         VUy37lCL4X/ckhypbAFvb0b8iNulmqLHcpDQukVajAjEs8tPBQzybSfYDFsCV+wKzNct
         f+sg2ySeK892sclmMasbthf7fk2uJxqpa8kfssbpIsFjH9bXIMXN9w+mArPcl0XTnE7g
         /6vZD+WdRerkjWDA11eD6/cKK0+EuDsMbU1j/I4erUBvqTTcS0LF53oHlXKkxdiTvtMc
         C2cYPVliROn4Nazz3OTjq5mvZ3H/djMTrlxcvF0Me4LszIfmlU5owWCBZplhdwepOHBK
         1xaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605349; x=1798210149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wWrkM4o6G0ofscaBZG2maVUIxlxYJianJ0+XhvenBKU=;
        b=OWS1jNXJH4GIOUWqvHEg44PXhVYwpc/yF5ZDWgO0mUnzNk10CWI9SCtJYO5dZZ/nY1
         pxN5Y7cHXsu8wCO4nt0aE3XePT1Xi/GKGz3sc3YT5iGTGdse7ZQgeqFL/pAKjdOkTM5K
         iOaYzKNhni8j96N0i6aSt+yTzc4yqCqEbDtE5smLHqsFK+pL78DCQsbHMH3bdbx2f+bn
         gOVVtfJx9ME3avTBVcmOAxrMie1DD3yddXE94tg1A0/bfVULK9Nd7CCcoWjbj4aRsewI
         vuUvWD7DRuUv0ePj5HJlCQAbO8z/0YaeSrps4x9udvUpMr+86L8nTRl+ocI+UW3s266y
         t3bg==
X-Forwarded-Encrypted: i=1; AL+hErHUuAGCfBIxh+39DoK9IC8eO/wABMVtpSXooQYjl3LkX/PE5dgmgNw7tJk5RnE3h8YLH/kbOw4bHcFg@vger.kernel.org
X-Gm-Message-State: AB4q+uHZeI6qRFLDfJgISJ81pkBmB2RC3UP5IhGlYd4oq/OdGklgEOkT
	NASW0Koak8pFt/1u2BWvG7kaOVEJhN3WvUEp08OY4pjk8ReNbWRLTyfU
X-Gm-Gg: AZFdTZciGMkZY6laOkXij73puUp3QhQMzCG3et1b1mQxBiZsrUuYCwQS3JASkQAUVj4
	u6kpC2PEqn6+0SMAJ6EFiQom4M9jQAWlaWPSTOq+ZXIM7sUyracttYxRUfBM0EvIlD+FkwHFGLH
	sNh1JuNNYefC3w33GtJ3i6WcHyenNY1efla9f2EFV0atuczutJfLSSlQe+1K/rnRkBHB29kt5VB
	UQvtpxumvcrs+4EIv9SPtgbLqdADWVLZB8UN3hsyXRoLGafCQx0b8cy2yflZ5kfUkiP0WFVVJ8D
	m4Ce4/uW7SEwO8275LK+U1pkmgMUFt2cKAfG0xLZbd8pp+9ekHoC4KdifJArcgwKoVxTH66rES+
	jclbbLKOGC7w6gi4ptzLVxCgZrGLbKm68+MekgGoF0OW1H9v5N14uXY59IxGtneIAVzDlSLi5J8
	AfmI1VDVZOaUhahZEbG/19oK1m+OPK73oeEDhrRizSpQjVdkmzZv8wnYZJ7eiSbKA5U55Y2KaUd
	SxxzIsGbzQz6nNKtsNuSXvEhLVR+XnWPxPI6sIcSWnzBZcv97nlH9L4BN4GfN+swQDcG/07hkLz
	lOayxYq7q/WqiGUOCStF5lJmg1B32WKiy2lNHI9LEO1f2GTQRGR1u81OdPs=
X-Received: by 2002:a17:90b:2dd0:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b97029eb81mr4840307a91.52.1797605349045;
        Fri, 18 Dec 2026 06:49:09 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3f8da9e90sm4364139a12.22.2026.12.18.06.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:49:08 -0800 (PST)
From: l1za0.sec@gmail.com
To: don.brace@microchip.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: scott.benesh@microchip.com,
	mike.mcgowan@microchip.com,
	Kumar.Meiyappan@microchip.com,
	storagedev@microchip.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] scsi: smartpqi: preserve LUN count across rescans
Date: Fri, 18 Dec 2026 22:47:54 +0800
Message-Id: <20261218144754.3482528-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The LUN count in a pqi_scsi_dev is used as a countdown by the SCSI
device destroy callback. The device is removed from the list and freed
only after the last LUN has been destroyed.

A rescan of an existing device overwrites that countdown with the LUN
count reported by the controller. For example, if one LUN of a two-LUN
device is deleted, a rescan restores the count to two. Deleting the
remaining LUN then leaves the count at one, leaking the device and
leaving it on the device list with a potentially stale sdev pointer.

Keep the existing countdown when updating an already known device. The
count is initialized from the controller when a new device is discovered.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: cc9befcbbb5e ("scsi: smartpqi: Correct device removal for multi-actuator devices")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/scsi/smartpqi/smartpqi_init.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/scsi/smartpqi/smartpqi_init.c b/drivers/scsi/smartpqi/smartpqi_init.c
index 9401d93..31adedd 100644
--- a/drivers/scsi/smartpqi/smartpqi_init.c
+++ b/drivers/scsi/smartpqi/smartpqi_init.c
@@ -2128,7 +2128,6 @@ static void pqi_scsi_update_device(struct pqi_ctrl_info *ctrl_info,
 	existing_device->sas_address = new_device->sas_address;
 	existing_device->queue_depth = new_device->queue_depth;
 	existing_device->device_offline = false;
-	existing_device->lun_count = new_device->lun_count;
 
 	if (pqi_is_logical_device(existing_device)) {
 		existing_device->is_external_raid_device = new_device->is_external_raid_device;
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
