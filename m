Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203128;
	b=BProTG5b5iBL8NXLueSCZt/OwqX9zzNZyQTHp/PSJJd99M3SG3CQMeAWVTqEoEZpd+Hr
	 vI5QYOlz5qUs93K5YBnJIK+fb0JDqR6r4FowmET/V6V6sxhl6YwukeQgmBC6+q4wymSgB
	 PXztxbFHi/yatQOXXsg7NeMHg5u034K9lalnx7A8GDTFNhS3+MFajzYq56IR/K20bFkud
	 c54y+WlL5mejyP9BU4AwaYD4Ce7CeYerQIYWzPXq2WhusQ9sQltDRk1Hmhvmmhd/pMWQJ
	 Zp5m3MUkZyBvq8VrulgMrerHKUWoI5ZlthLxyUK5M+1pGm0sFQzYvPWW6BfDGrGKnAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XheHZTck+wTf9Y4zdZ0AzYkr0Qo3NIvgj6TPipYSEPM=;
	b=WV2hKBu7uq/hAalaIrgDuGl73DUl1D1kNei2yRPv9k9lNjCEiQpByJhhsSRcm/3pduzU
	 2cZGm0tj3NgdO2vsEP1ewfL4mUYTdJMnjtqRIlbNaddfchiin3OVkUppG1fJ26Vvxmehh
	 IVh37+EbySTc1ltQunBWOnRpR2XP5qxQNfmcE9v9rBsbnbBhuRf1f70nBQJ7EWdwTVEir
	 UqvmG1xu8JC3/odY+PDSspOXZfT2iuKJ2MyGGbX8CXQ0pVZj39Bqpvhv3eFEOBvfW8U1N
	 FM0Z6Pzp/+rFxMEIlRabkChDHINiEFs0KO/P6npcwIV8TULnJACT/zLSuIqdikv1m+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBCk4APe;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AC4606A32D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73AC4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBCk4APe
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7170342eec.0
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203127; x=1797807927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XheHZTck+wTf9Y4zdZ0AzYkr0Qo3NIvgj6TPipYSEPM=;
        b=CBCk4APeIpqnZpeIrlSnNrTmiSwne5v1CjnntHptHB2GpQY5URnONnmeaUBOcg81+8
         nvifw/JJRWMC9xFrahu2Pcj1BNCv3nAlQ7HPT7OZYNrj6LrccY07fRKyq27odokHsLcz
         4cqLawMzM9u7LWhnlL4fS9MKiMNQRoFvUEFYdSc91/axMOXU4xuy76AWKtHuLxUsV/wU
         EBILynH/G+cLwDKexyF8O2XNXtd7tEhBG27U37gW+zS5y1Gn4PHor8bKnCKKj8YiEmv0
         iIUdcOngUwu455M5VsuldgkfWV8z4TMvBy5FdKnRLZoNQHrA9OFYEm+gQDBTz5QrU07l
         Dt/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203127; x=1797807927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XheHZTck+wTf9Y4zdZ0AzYkr0Qo3NIvgj6TPipYSEPM=;
        b=Lk3+r0ND0XP40bP8pieze1+mmPbEldtdrlP31OSeSJdrFLiSlD4+0kqzlzPYMxaUil
         7QbjHVe0hbk3sAOTzU6oknowxwHmwkIEBPmtiCYJtFeT41YNTXc+zi6ywHHVyP8HxuLe
         7omao9EqA/j0UIukJL4CCjBPzK7eB5Pa+eeIektfW3Xs4Llw1gWAc24Os+FZBcAIhL6y
         xF/EYr3QxXUOticpvyrpae2ISXFmnAccZ55sHbhP5oFfXhoX5nnF330D5G5B4CwotBF3
         ghNXVeIwwKrCoNrksTiYpRgZOTnMRKgSYXLOQsAX+21u22UAet6/xXqEovEc2Xe3Xv7R
         tmCQ==
X-Gm-Message-State: AB4q+uHLN8q3vg46eVx80CAGugyxOioyS5RBeYf5DTP8+wl/2krHjV/U
	Fpfj2Ua6lIzI7zee/aaB6Nc5gdnFfJxJ+FF2NrjC2QYqjCY7jnVZQ1ev1wsN0A==
X-Gm-Gg: AZFdTZcbaw3aIpmBEwqGofHFgb4NhDJ++eDyCO0VQXFhAccN3Jc/p9rX1tHr1z2GSmN
	XHF6blPYQnCUbIlCNQ2MkjNIT7JMh41OwVnXkzQDCJeZgUTE7L/PakJmyhYNWdq7xuqevOGcHyi
	UHpCph/crIlE8C5qrcgjE8g+pYqHKgqNTvamIIklHMIdBkGo5weooTO8hwqU8JLfSQ7uOCYBnhd
	iUKp0NlXHCBgPw0pkheBRL46rhCKZjdH4meTiGZmPbpNfbKBsPrsEkMinINeUFfB4IUBp0vMJDj
	9P59kbmPMy+r+UZGVFiQIiKwTQgbaP3hIOuJxP5NOm7sdFr2uSIjfmb05efQvXCMntP3PTAwFx3
	SRoZ8WO1iNuE6VIMi+mBmTW3a+FRdqtB3fvtRIrA/6lnpwsByf4NeRdnyKHOdOQirF6t5Ww5cO8
	gWjdS22rWiKIF9/lizhVK0LTbZby3naWUJLNPvQfEE5AHoYYZHWPRJRxCWrcRk2UcIxr1CZ3XpR
	ZoF+4yPD7hchvX/Au0yv7mlpHyIKB3yAd7/gm9YJB6v13OuVqblRF4IubN+BfZp55elF3Mb8xch
	yraV0QH84tnuZN0vkKmhHwdB3yBhfQdinHXcV20Pca+YnmGhQrj6b09rqdS0xQkhaG6IdXssUzf
	rWLWkjdVONnIh
X-Received: by 2002:a05:7301:1689:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-389fc98f854mr6013295eec.38.1797203127518;
        Sun, 13 Dec 2026 15:05:27 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.26
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:27 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 15/16] lpfc: Add support for CMIS_RAL_ACCESS mbox command
Date: Sun, 13 Dec 2026 15:30:21 -0800
Message-Id: <20261213233022.89178-16-nkirkland2304@gmail.com>
X-Mailer: git-send-email 2.38.0
In-Reply-To: <20261213233022.89178-1-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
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

    Add support for CMIS_RAL_ACCESS mailbox command via the
    passthrough API. This is required to enable future support
    for reading CMIS-capable SFP data.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
---
 drivers/scsi/lpfc/lpfc_bsg.c | 1 +
 drivers/scsi/lpfc/lpfc_hw.h  | 1 +
 drivers/scsi/lpfc/lpfc_sli.c | 1 +
 3 files changed, 3 insertions(+)

diff --git a/drivers/scsi/lpfc/lpfc_bsg.c b/drivers/scsi/lpfc/lpfc_bsg.c
index 5441fd88a008..f28b8f593755 100644
--- a/drivers/scsi/lpfc/lpfc_bsg.c
+++ b/drivers/scsi/lpfc/lpfc_bsg.c
@@ -3499,6 +3499,7 @@ static int lpfc_bsg_check_cmd_access(struct lpfc_hba *phba,
 	case MBX_SET_DEBUG:
 	case MBX_WRITE_WWN:
 	case MBX_SLI4_CONFIG:
+	case MBX_CMIS_RAL_ACCESS:
 	case MBX_READ_EVENT_LOG:
 	case MBX_READ_EVENT_LOG_STATUS:
 	case MBX_WRITE_EVENT_LOG:
diff --git a/drivers/scsi/lpfc/lpfc_hw.h b/drivers/scsi/lpfc/lpfc_hw.h
index 515c00ec0ffc..f9e03024af04 100644
--- a/drivers/scsi/lpfc/lpfc_hw.h
+++ b/drivers/scsi/lpfc/lpfc_hw.h
@@ -2015,6 +2015,7 @@ typedef struct {		/* FireFly BIU registers */
 #define MBX_LOAD_AREA       0x81
 #define MBX_RUN_BIU_DIAG64  0x84
 #define MBX_CONFIG_PORT     0x88
+#define MBX_CMIS_RAL_ACCESS 0x8B
 #define MBX_READ_SPARM64    0x8D
 #define MBX_READ_RPI64      0x8F
 #define MBX_REG_LOGIN64     0x93
diff --git a/drivers/scsi/lpfc/lpfc_sli.c b/drivers/scsi/lpfc/lpfc_sli.c
index 39231f782d46..9b88fa0205e0 100644
--- a/drivers/scsi/lpfc/lpfc_sli.c
+++ b/drivers/scsi/lpfc/lpfc_sli.c
@@ -2771,6 +2771,7 @@ lpfc_sli_chk_mbx_command(uint8_t mbxCommand)
 	case MBX_LOAD_AREA:
 	case MBX_RUN_BIU_DIAG64:
 	case MBX_CONFIG_PORT:
+	case MBX_CMIS_RAL_ACCESS:
 	case MBX_READ_SPARM64:
 	case MBX_READ_RPI64:
 	case MBX_REG_LOGIN64:
-- 
2.38.0

