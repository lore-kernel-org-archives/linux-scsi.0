Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873981;
	b=BgS4cOK6KEGFz2uo8hfgmk+X0v81SE6u9ZivGShug66qd7tjRDVHuITPr/em7hEu1+Z9
	 x6N2Nirx9IzqflrhL3p4GGYQGGHwbSFWpZifO0o8coOg+6zdu0UxVEbETMN4Mszx6nHxP
	 hSoGweToq99lZPce20o+udFTsr7n3+sHx/7ZSpApNVlRpZDJYXq4vToKm9nZQULC0NMPs
	 9IkHoWgRb+k5jBtSj1A4Mnfdlxo1INyN3g8qF9WjO1v384X8DSSmA3galq3TVX+0K9yar
	 Ek0FefxelYhf4WQx+O7ZfhZMD//t5ZFw3k8jAmWu6WKgkIQjnKqRoWdqXP3X3X/ling==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873981;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=jyr+0JTljx6LUYnHAtIx5hN/exce7gMjo5bprX6IDT0=;
	b=U8sygppnBwnC+ZEM728Glr+9udRhaN0rQ+rV8crA9ivG8ERpctRmdpdRyU/oJWBHmQ3X
	 bANbb8hZpljlf0rmEO3U4FZElUY0FKtoZ9TOXaBhkK4m30p72v/hNhkdnCJDDPVK//8Px
	 eoh1vD4W+UdshIQaBPyqmYWhhjhCX0MWXPVjtMDaMoxm4gF1jmr1jwc798Q8f8KDShaIS
	 W5ynR7SSnN1mK7Mkz84TD/ji6OlNoJQX3HufjYyxk5B86UdkQz1PbhZeT1gZbSsSdSLp3
	 Q4FHkvKseGUVZGgbEOIxr8YDIPde96WJGPnlb5jiYRtl+QkQ/2bpAuGnE/BoCT1htXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=I8ICdsuP;
	arc=none smtp.remote-ip=209.85.160.227
Received: from mail-qt1-f227.google.com (mail-qt1-f227.google.com [209.85.160.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77104606BA4C
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 17:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77104606BA4C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=I8ICdsuP
Received: by mail-qt1-f227.google.com with SMTP id d75a77b69052e-56076c6532dso18297021cf.0
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873979; x=1798478779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jyr+0JTljx6LUYnHAtIx5hN/exce7gMjo5bprX6IDT0=;
        b=LlJnjHwgjb+ag152PmTzG5DCDiB5RYPWglzJN0pZCd+Xom+yJXiKIZtp8dbyFlcku2
         ogyT3zJXnavg4lgfLnaV/yFow+d27J6fcidf2d7eRwNrHpwTOEL5yPHHKoCaTHmTmDrU
         Iz45kooIRBeVneiIhy+biiMZw4QarKzXN+MZVi03vBfDbgSg0L1gDjP8aOWkDT2lY7IO
         atq+hMnxARa89rQknYCLxJMzbLG9M7gtes0lDxM0llR4L6jmbBYMGlMFTMAA8mWRWCnJ
         iRvCYUaLR98E9/c4ktyZ5mqbpJrC/QPe7Is1Dic6kTK4AF2jyRLR3+cVLdSB6LDx+6A2
         NQvA==
X-Gm-Message-State: AB4q+uHHAEPHxwoblBrWUoebwQqS9+10p84ux+Eltw/O4KD50/s7kP0Y
	7Onw4xCFh2aw3RNLmQNix8RDPOmYkn0o39yNP2qQ1mXTvSDlqbzVUtlVXP4FH4L3wGc4uPHMlvN
	Aq+tz0CuvfEGtOq7nE+hf5dtW7kJb9zMlWdu1jmySLv6QLyKufB8yDqn6enNrAUo73e1svKTTyD
	4BQNnZqTDz22AlUQw9kX1DFiRJuaozLZdEUPcy0zgqmWxL+MzqngktMWw/NFbgkTzrsJStutKwo
	UfEJbcyOrJsKVZa+hg=
X-Gm-Gg: AZFdTZeAZNXlr1I6KjjmIYiFsA4ixCbMQNwVA3IPEf5zhfLgMl8iO1Vl7aW0vnkCUgZ
	9lISD0f6LyMDXsxnrrsF2dFWvE686KIcjIgS7f2gEG7iRQSJhbfAQ3qHZQgMJ899tCBRXlV+oQV
	V9LgzKF40VLCZNz344SpyX3JVAEOUroVvqZBP0NARGRGQnaV9weEZiQscT0tog6yjF9+qyJV7Jd
	4nXoTCebLFId7PELqwqe3JCJaMGebgZYkYBdiihCdP/UOXc+X3qeXaUpG+TsoEZOyjzVCMGcGvI
	cvSywKw2ghqjF2oL5e8v9lsVpgMw29t7jDepYoRPIrkmGEg/HUgOn7OpxguEKvenCyfJhchwbg1
	M8ImLhMJnJnsUaD+HHzYIyIULDJKJyGf05L/vn+Zg+9MlxbO+E+vJVIgwvuBcNxDNZsxA7Dsghi
	FhoNGsrZj3VvGIrQwOIGGAM3zVteUTN7qMTTQ3KDjp+QGq5bJBbX4=
X-Received: by 2002:ac8:5f95:0:b0:55e:c53e:6b62 with SMTP id d75a77b69052e-5606a4841e6mr138334601cf.10.1797873979254;
        Mon, 21 Dec 2026 09:26:19 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-5606a6595b1sm1331731cf.11.2026.12.21.09.26.19
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:19 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1c04a487203so8456605c88.1
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797873978; x=1798478778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jyr+0JTljx6LUYnHAtIx5hN/exce7gMjo5bprX6IDT0=;
        b=I8ICdsuPLcBzvu26O4zxSdURdSGGsROngffRVm/gAG6xejA+HPap3Yn97P1QdlbYP8
         iEEcZR9UkG/iKLGNMc0tkok2jMo2PvLYszstUVB9Yo6VaW65GLu2ob6gexlFxS13lBXx
         qC0ipKcI1c+SXSEV43ERc+TqjH5iHeoLRdI9c=
X-Received: by 2002:a05:701a:814d:10b0:1bb:388e:31be with SMTP id a92af1059eb24-1c14e5f568bmr7569227c88.7.1797873978078;
        Mon, 21 Dec 2026 09:26:18 -0800 (PST)
X-Received: by 2002:a05:701a:814d:10b0:1bb:388e:31be with SMTP id a92af1059eb24-1c14e5f568bmr7569170c88.7.1797873977263;
        Mon, 21 Dec 2026 09:26:17 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:16 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 02/12] scsi: megaraid_sas: validate sgl_off against frame size in megasas_mgmt_fw_ioctl
Date: Tue, 22 Dec 2026 07:04:50 +0530
Message-ID: <20261222013500.1464892-3-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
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

The user-supplied SGL offset is used to locate the SGE array inside a
fixed-size command frame without checking it against the frame size,
so a crafted offset can write past the end of the frame.

Validate the offset and SGE count against the frame size before use.

Fixes: c4a3e0a529ab ("[SCSI] MegaRAID SAS RAID: new driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 75972a16097c..ed5c58d33e05 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -8282,6 +8282,7 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 	void *sense_ptr;
 	u32 opcode = 0;
 	int ret = DCMD_SUCCESS;
+	u32 sge_sz, sge_bytes;
 
 	memset(kbuff_arr, 0, sizeof(kbuff_arr));
 
@@ -8302,6 +8303,26 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 		return -ENOTSUPP;
 	}
 
+	/*
+	 * ioc->sgl_off is user controlled and is added to cmd->frame (a
+	 * fixed instance->mfi_frame_size byte DMA pool object) to compute
+	 * kern_sge{32,64}[]. Without validating it against the frame size
+	 * and the number of SGEs that will be written, a malicious offset
+	 * lets the SGE population loop below write past cmd->frame into
+	 * an adjacent DMA pool allocation.
+	 */
+	sge_sz = instance->consistent_mask_64bit ?
+		 sizeof(struct megasas_sge64) : sizeof(struct megasas_sge32);
+	sge_bytes = ioc->sge_count * sge_sz;
+	if (ioc->sgl_off > instance->mfi_frame_size ||
+	    sge_bytes > instance->mfi_frame_size - ioc->sgl_off) {
+		dev_err(&instance->pdev->dev,
+			"Invalid sgl_off %u (sge_count %u, sge_sz %u) for frame size %u\n",
+			ioc->sgl_off, ioc->sge_count, sge_sz,
+			instance->mfi_frame_size);
+		return -EINVAL;
+	}
+
 	cmd = megasas_get_cmd(instance);
 	if (!cmd) {
 		dev_printk(KERN_DEBUG, &instance->pdev->dev, "Failed to get a cmd packet\n");
