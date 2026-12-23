Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020752;
	b=WLJ8ZF5o9oce7sP8XgBaj1Adk+rxFEjVvudon9RPO1d/+LlBPwrLlMeCwDKLBBe1lVly
	 yKaNI+uXfOU/xHEEayEmMUnTan+kGbt4DJ1SiOp01xBD1/fzficgWFVSVryac58Hpw0N4
	 s4lce0XqNKDCw6kysxrI4fYUWYk4vJXdrW2GhzONBlaG3QirCP9GJK7ziCUOZjYNWxEsl
	 EO3QCZN+AxRMj8DY0VOEJScA8UptypBSDlB1c+PNy9QUQ1SDPP34gbEmqNPj5lLXOydn2
	 Ie+vpCYURUk4SX/hPGM1ulb4aTdMdtjrBvGxz0vD+b2M6+i665qohHD8r/RIC/lVgJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020752;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=AZ2xp1+adX/D1twmfOIkDwIR7Bo6kjrUW22NdKP8n40=;
	b=mVlM/ni+9/ut2cdzwk6wRuJIyst2JL9O+rRyvYoHivRyowZuUpViwKDp9UKq7FNakLD9
	 441s9dT9xAKl64Bi2RMDnqO/n66YjfBcfkuqyFGmk0i4ep/C2HFa5W4yBUyxNAlEGgVpz
	 z5x1pQrxX+o2/RDR/O8qNtdgScps0UU6MIcVNi6GxgYsfTNEA+V25/7bIg+nzNFjAMGgh
	 0qwXoJELsUjRfGE470ak2zCuRSFdAtfSVmYuQGDz+ii1IfvPhEviWugJG2NUOAUfI0Hop
	 WipA4gYyRNuDY+i69YunsV/YPvOTN29cFcI1t0zKwn4B4ZNl6RmIB6cXzhyl4tPfQFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Gp4g/gCg";
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625A8606A333
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 625A8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Gp4g/gCg
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1223037a91.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020752; x=1798625552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZ2xp1+adX/D1twmfOIkDwIR7Bo6kjrUW22NdKP8n40=;
        b=zeOGXda8F9VzVtjyYX0xegH8F9zEF/M5suabz7pvRKLVpkF/P9xyUo6GGPiZwDvFbt
         jDkGMEMqIJx4siIj3tET6XjHICfOKTNhGROBB7EPXTWoemSb56BxsVRs7hYJoUMAWTWn
         LTogh3HzyKC4Hf1BuRwx+b0tmJnkAp21CH79I+bZV/c4HuUf/xZaI8dyr1cVPdrQGpjs
         FFiqDf3yP7y3SqEpqVbw4c7NOXVPGCd5D5LD+A0I9u4wRr8Z0NpVQnWLUxlaNK2hL/eH
         WKyuP5OcSqGtFf5DDljiwlEBE82N0PykDSEA2YS4/W8GlBYYF3vPMFvFVlXP7VZmKzeS
         VJuQ==
X-Gm-Message-State: AB4q+uHpyYmPMYXJptnkLIrjagPEYqAHvxChZWVGmljFSMQLpSO57MS+
	wGN89145UNWXlDzgZHjCxuZcVp6XOo0+LXt9AIrqn4l9zHLOjxE1TfvaRTL4X9YZApmxJPhMqSk
	wjLILSLSzGO/3cFKaLVBQZUtQ6tcl0EVleWY+CDJMJv0g/CGScVfMBNai91dFWAQNnP81TKVgq0
	RQjRRZqRufYtj7JEY/MmYJ+qa0d2djTGWP4YCDXTTZhjAFAp9TNLoYE312tHUSt0sWIo+/Rb4dJ
	b7qPmmzMtj37RG5FB4=
X-Gm-Gg: AZFdTZf3RATNYtxo2CY8wTfi1doSVWck4hCV8HRkF02tC2VWMpPEn2XdPAVg+Dv8fSw
	OVcZwtYWMOZLyObJDJMv49wxYnGRRFIXb2buQ4qcG43BOl3Nl222bLeMH15M3Sppajy7Vw9q4C9
	8oOboFYuBoFQ8oW5PtpRE8Bvl8WvUBgUuxHqOFwgs6twNYnCItWg6U5DKaXhM0GXB28mnJzwr2k
	AZcCvaj62qKTYChnkTd/MlL3G2fmsJLIT8ET1hnkIGwIdQFq1mppcH8eSb8st+S58zF43eliosW
	pNmbJm/2yVdmglUdVPxCGZfzdMRO1Sye5D4/B674ojUYb+Sct5Cqil7WTLx9jfdcYCddKFbNty+
	1IBA5uNM+GLtp5lhIj/XsxChRarFp/K6Tup+Rd5vwTEU+rnpD2yQhRxrZiDer22yGRQRtY1LTGj
	EapPyGDjapoWj01/WhVGIs6KPGoXH4yTnjbv98YSGR+KPfWNWO
X-Received: by 2002:a17:90b:3e82:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3bbbb4ba86fmr2609952a91.25.1798020751526;
        Wed, 23 Dec 2026 02:12:31 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb8155996asm5400966a91.8.2026.12.23.02.12.31
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:31 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f55dc6138cso17312365ad.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020750; x=1798625550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZ2xp1+adX/D1twmfOIkDwIR7Bo6kjrUW22NdKP8n40=;
        b=Gp4g/gCgsdCFPIT0esWJ+Q9SK8h/6h6pqMSBmb+MeDLgey9Dexnf7qZWToUMVF8rKH
         /FB5Esjix9Rl3LriV5xWy+5pTC9zVxtdiO6fBH0K8KtBbdL6NEbwEfBIA5XidGsEELVg
         F19ZQQPDMnoH5cySgvkyEANlLekqi+duei6sM=
X-Received: by 2002:a17:903:41c1:b0:2e6:f3ed:a551 with SMTP id d9443c01a7336-2f77213cc78mr30781315ad.8.1798020749996;
        Wed, 23 Dec 2026 02:12:29 -0800 (PST)
X-Received: by 2002:a17:903:41c1:b0:2e6:f3ed:a551 with SMTP id d9443c01a7336-2f77213cc78mr30781125ad.8.1798020749419;
        Wed, 23 Dec 2026 02:12:29 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:29 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 05/12] scsi: megaraid_sas: clamp firmware sense length before copying to sense_buffer
Date: Wed, 23 Dec 2026 23:52:09 +0530
Message-ID: <20261223182216.16251-6-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
References: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Firmware-reported sense data is copied into the SCSI sense buffer
using the firmware-supplied length without clamping it to the buffer
size, so an oversized length overflows the buffer.

Clamp the copy length to the sense buffer size. The length lives in
DMA memory the device can change, so read it once with READ_ONCE() so
the clamped value is the one used for the copy.

Fixes: c4a3e0a529ab ("[SCSI] MegaRAID SAS RAID: new driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Read hdr->sense_len once with READ_ONCE() so the clamped value is
   the one used by memcpy().

 drivers/scsi/megaraid/megaraid_sas_base.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 7b5e3f196116..bc5366a06d77 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -3704,7 +3704,8 @@ megasas_complete_cmd(struct megasas_instance *instance, struct megasas_cmd *cmd,
 				memset(cmd->scmd->sense_buffer, 0,
 				       SCSI_SENSE_BUFFERSIZE);
 				memcpy(cmd->scmd->sense_buffer, cmd->sense,
-				       hdr->sense_len);
+				       min_t(u8, READ_ONCE(hdr->sense_len),
+					     SCSI_SENSE_BUFFERSIZE));
 			}
 
 			break;
-- 
2.52.1

