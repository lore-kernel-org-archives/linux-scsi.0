Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020748;
	b=G93iMtxDbV10KzGYE4vDqsxYBxWgQUVCNM7O3ZlcohHEZH4XXt5hOvrhwkktLOYyt6Ix
	 ptV6W1c/XsUrsQiywfugDTvfuY5BjhXxrk1X0IBtUQsyWNxWeIgyLo+6t82TWivaK3G82
	 HdSulyWvGrXebbCT50q80NjoSt698NF1X481wL879ltqRMzz3rSVzFSCGYenES5cj2msz
	 kdWBIGXbdECx1D+2qrAd1P0ffAqKMt2nZK+lvFhMnsh5vfUnxH/Mgam8dQAPJmpCGLQz2
	 IScu9GFXVeWZUzb30jI8AOynzQICoWW4A59oATRRNNhOEtUugXaoSKZrjwYpwa42TNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020748;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=TYgfMEl9SN1rsJtyUMFTKRmls/1+1tiCpXXeKl20GK0=;
	b=K6HWF1Rav3mvFX39IZUjciodcxiCiW3TnalgRNSlJkcEWMBUKEIlFEabqakyadQOFjEL
	 Y2j7NgIwfs6HvLZMhC3ILd8iZyNPGmQ7vHCt9ryB3oIaEY8ZHVQI+iYOls/z/mEMVGDYn
	 0tEnx6R2toT2o5Hb7gncikbCYNLwseN2EbVJh8+LwxAjN+B+QOXCO2tB8pmup9mIxMDrv
	 CrgqoYl7vz37SqF5aPTlB8XrnRZiUA8mG4Um5vu+kGOcU8sDoXnRw0nF4/NHWlU/KVWYo
	 C6yRq0i7tz9nXSnoRyzIh71zjAkVe5ZiRglPCSDus4mQz9/Xfp2s33aVbTJYXiakBIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Jawmkx2o;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782D1606A334
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 782D1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Jawmkx2o
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so830467a91.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020748; x=1798625548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYgfMEl9SN1rsJtyUMFTKRmls/1+1tiCpXXeKl20GK0=;
        b=z+oerjJLTjLZliFpRSud8MlSlHoTzH2WpuyPz9Lflc9XN8giEp+W/Q7tKdnoDeBK3e
         KVEADfjI51uBb/Kdi0p8uJfxQf3+KdejNZJWu/h7yNSwqHKGF2uZu1N3DzWNlgyfxsgc
         ScZ58y6k2JozTyaxTn/0lujDknQ/eOLvvN8pCo3NODxpXyfsWAQ8xGOFxYTEE6h5huCi
         OYiGqes0kwJpm0kaopyceYmUys7lu7S3q+mAjazBaVQDxFEpuEGSfZjAtLuw7OhDHFrw
         eVSCAejE2uCHX+mIDeBLisdZ1xY7+rzocTv8uS1sKSDbwQUTM3UfOdwB6KKQ82GJ+zh/
         5WuQ==
X-Gm-Message-State: AB4q+uGUVGoirq2MzwdfZgdVv/pUYaOqsQNm0btiF+cDzDmb0CC4nfCR
	WjYfE79rG3cyVJnw8OuANha904Hhlr0aUH/POjo71BAQEsCn75iqYQwt0Xuw1Fsxi9bgulZtaD3
	gfrwRjIdtPhp7GYrFp6TYvFthrDIvuVoVwT19CQhgWBJnN9CSvTbcKcfcjhJiRu8NO/jNjI/eeH
	vUXxU9GBCG6J3hiInKnfNdALPLbSZTO+jRV9Y0gkHKvzPUCTZEgohBTZ3A3Nc5wCwsscjqo4SL5
	DHVeLGEJIMMrXvCHHY=
X-Gm-Gg: AZFdTZdATLO7YokAJXzWNRiVpnxADxMfWVKxLcgQMUjE6/BXXPsDYpWrdvBGprG7jWN
	8zmpaZQBlrh/yHw7OX1TlzXaX0vZna27J879SQAyMwAcf6Ss1XuUq+/8kI/6KuiMDZuwHOJKqFY
	mFhwsGaBBjUf1g/qezPMe/l3377y5LLD9ikgE60+bTV5aJlwV3m+2E7sUCpW18qFPXMYM+bOg3j
	94isWaAIm2UY1aUlStPTToPONJRnut4Q6EThJBOBwIdvY+sVh2UR3f/0o2A/7gmkm1DhNkDLeVd
	nEDYJaYC7ym0BtcTX+TScBH5YTzVOPK2XpCvL4mTA8JHe2YvNwVm07ENqB7onCqEv3W49Oqektc
	KYGRjF+xZiyqOSYuuefwQLhcK0toFNJGgj93nWW9AOI7IXLchfIjiyYr3X+xV4XgiwWMqXgln7b
	BMpVugzwmMFwxyqKoZNMwj3OJJdjzYq8gr5vEcNXUMEPN6qjTJpfo=
X-Received: by 2002:a17:90b:33cc:b0:3b9:48d8:46d5 with SMTP id 98e67ed59e1d1-3bbbb7d3e31mr4530852a91.42.1798020747640;
        Wed, 23 Dec 2026 02:12:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b99fcc3ad6sm3353082a91.4.2026.12.23.02.12.27
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f79fd09dcdso1855905ad.2
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020746; x=1798625546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TYgfMEl9SN1rsJtyUMFTKRmls/1+1tiCpXXeKl20GK0=;
        b=Jawmkx2oJe+IN9fFY0HwmCIVxx2AhV8h4Bm58Az2Y0YHS7oNy8GmdhxF0mAiVOG+b/
         juvW83f2A3nSs57lF61f4rz42vgOvGycV3Fi79CmhKp5flziz8XnAz4h4cTqJJlnPfBC
         mtaPPLW4EW2IJeX6loLNaJc9eXXOEZjsg26K0=
X-Received: by 2002:a17:902:e80c:b0:2f7:66f9:c653 with SMTP id d9443c01a7336-2f7722ea32emr52078205ad.39.1798020745723;
        Wed, 23 Dec 2026 02:12:25 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f7:66f9:c653 with SMTP id d9443c01a7336-2f7722ea32emr52077905ad.39.1798020745096;
        Wed, 23 Dec 2026 02:12:25 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:24 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 04/12] scsi: megaraid_sas: validate SR-IOV VF affiliation size before copying
Date: Wed, 23 Dec 2026 23:52:08 +0530
Message-ID: <20261223182216.16251-5-sweeti.vandure@broadcom.com>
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

The SR-IOV VF affiliation response is parsed and then copied into a
fixed-size buffer using a firmware-supplied size and entry count,
without checking them against the buffer's capacity, so an oversized
report overflows the buffer.

Reject a response whose size or LD count exceeds what the buffer can
hold, and request a rescan instead, as is done when the DCMD fails.
Copy the validated response and zero the remainder of the buffer so no
stale entries from a previous, larger response are left behind.

Fixes: 229fe47cd046 ("[SCSI] megaraid_sas: Add Dell PowerEdge VRTX SR-IOV VF support")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Reject a response whose size or ldCount exceeds the buffer instead
   of clamping the copy, so a truncated map with an unclamped size or
   ldCount is never stored. Zero the rest of the buffer after the copy.

 drivers/scsi/megaraid/megaraid_sas_base.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index b88ee4daef48..7b5e3f196116 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -2560,6 +2560,17 @@ static int megasas_get_ld_vf_affiliation_12(struct megasas_instance *instance,
 	}
 
 	if (!initial) {
+		if (new_affiliation->size > (MAX_LOGICAL_DRIVES + 1) *
+					    sizeof(struct MR_LD_VF_AFFILIATION) ||
+		    new_affiliation->ldCount > MAX_LOGICAL_DRIVES) {
+			dev_warn_ratelimited(&instance->pdev->dev,
+					     "SR-IOV: Invalid LD/VF affiliation (size %u, ldCount %u) for scsi%d\n",
+					     new_affiliation->size,
+					     new_affiliation->ldCount,
+					     instance->host->host_no);
+			retval = 1;
+			goto out;
+		}
 		if (!new_affiliation->ldCount) {
 			dev_warn(&instance->pdev->dev, "SR-IOV: Got new LD/VF "
 			       "affiliation for passive path for scsi%d\n",
@@ -2627,10 +2638,16 @@ static int megasas_get_ld_vf_affiliation_12(struct megasas_instance *instance,
 	}
 out:
 	if (doscan) {
+		u32 buf_sz = (MAX_LOGICAL_DRIVES + 1) *
+			     sizeof(struct MR_LD_VF_AFFILIATION);
+
 		dev_warn(&instance->pdev->dev, "SR-IOV: Got new LD/VF "
 		       "affiliation for scsi%d\n", instance->host->host_no);
+		/* new_affiliation->size was validated against buf_sz above */
 		memcpy(instance->vf_affiliation, new_affiliation,
 		       new_affiliation->size);
+		memset((u8 *)instance->vf_affiliation + new_affiliation->size,
+		       0, buf_sz - new_affiliation->size);
 		retval = 1;
 	}
 
-- 
2.52.1

