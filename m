Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873997;
	b=XoJP16KGDCwv9mP/0FNcTtIc7r8ivg5Z+CNxwPK5V/KuH+KZDn3fZ9NuT4YsAKFIeXGt
	 2EV9x8sXjjcxBWKFS8Nv1xfZxNn1IxoNH/2wXj06s2oiaO33swkZT2FZN8RD86ABoGOyd
	 vwKPBjkdyTC6XEjCPcqF8BTiu4tm0dCxyMF9WlJyPVkhmXo2nZkc1O8iDT17cCZIb9KuJ
	 U7NuumOAZPIXNkA2V3cP0LJEpB6twBv/feuheS15Edrmd9t3C7MRzm/bcvNqKtH1ctOn8
	 G+xtS8js1tBVKAYnTqiXVqcOzL8cZVOBFroTqX3pil4ic1vwJo2kFBrFuBgu3DXcH+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873997;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=tENBOM24CWWQ2g14MZ2khrzA/UyglSZ2Ko5Xako2KeI=;
	b=ftQhRUZHuWgWCeMtl7gCaWPinpKU3V5ZjhNu/7qL+ZmuVmc6OTmhLvZpCAhJ3DJj7O6o
	 NVFyzJHDTQ85y2Xx/W+zHg12SmlnEnlg21zxCXshjHSKOdy6DPcpZ09+rm2zk3ikJxcC7
	 9/HyqlmcMXZhm9WXQPr6qx45Zm7Y7WE2LvlloQjew4ehKE/my7Uf3cPLdFg1n3KWN2lmC
	 dVNQlDYnfAv2/jxIXgRRipXWAWRXBKig20XjYbCtNX3qk9Tu5F+08cO0KM453qTEwlhts
	 rW5LrJnEtMsRudt+AR6yVMy+zVdvfzxFVOtO2ClTiTQZ0jJRJ0iMrv91WwfXap67/1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UfxXoGEh;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A245D60D51FF
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 17:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A245D60D51FF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UfxXoGEh
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-38ab5b0184aso3587617eec.0
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873996; x=1798478796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tENBOM24CWWQ2g14MZ2khrzA/UyglSZ2Ko5Xako2KeI=;
        b=F4X3S3SKEbLkTXrDYIMRw94jKSeX8vgNakYgkxUGmIr9uZU9IAfeRbToUJZ7PRrNSg
         bKaLWkK0V0Q/UKWiGywapuI49HXKik9UIPdibebew0fkf8WnrJpzRTm2DN+krW8XOpnR
         uEsvno2/eBGV8qw9jIFRwsch3414koxU5Zn7gVgSZDYiVvTYHGhMlrV0anlHo8AvlYOj
         ulbGYZM5zEWi5A4xJIjvQq6O55ZEs2JYFfP9Z2P95CARrVyUZzZiIOQD7vcUKQ3VrYeE
         UOxxQjhzaijIPyf7dB8YNlxAzldgteSsU2eccofny9XusZEGTHAoZLNR1Fmxd9qBMZpb
         kS4g==
X-Gm-Message-State: AB4q+uFIxihZMf8gaR/S08FaA1dDWKyIoC5QpXH39FK17SpNRLIr1NAT
	oTJlcwmW6xIctKS2ZOgkr8+Tq89LUzdqjd84PMsOyIBQngWx2gb2oR77BbtZ5EFY7F5UvfeQQIJ
	RzTHB0z2oD3LrZu5CvImGQtWKRHOUTKhVXT6ao1ihf+ARWA0q1can4uuYOMP6wrm7dWNdGVLv/L
	hjUKdap+ZQK9kqlFBnTDrgZ/LhXmyoNActIi35MUOA1vv5ojdW79ay0AX1biZjvucYw30YtMG9D
	PH6SlvoYgBzlQpIE58=
X-Gm-Gg: AZFdTZcXn4BPgxRik1e8U/WX1qtBRqOTIR/UKwWw/PDZ9yoQFpXokQ8S/9L/Z2/V/60
	9IIXqQNFe5+5Bbu4K/cGpo4ud1vK/bLBQ2444YWeyovq0iUc3JJfBF9qdKJ3f5UOy8Z6ttXs3HM
	/TGdHHVhAxryyvMrF/KvRoUdWGbud8m/i8wUMzTn5SHr4pJp7cXJdBgLb4JKvqiU1xLOJZ9dvVz
	eAsmM25r3c10XUfEdjwq4IB1LSnXwnD7yplsG36c5RaNcMHmUsO/vJTvMIN+Ji4J3Wq5IyxYw0F
	sH6mGEIJepEkcG0cG6mGrzzAD6N/lGieTMGpMMxrZRQiQ1BEZTUHD1fkIpTEVkYwRP/tKAlAklN
	vNlTDuVV4jmKfPOZ+ugSc1kaB5whMn1kJEDBMtYiSnNJn/9ODYexeADPwmMSsQEHg3yQGPky7z4
	M06jFpXSD03huXut64azb793kYRsf3FK5cmQPqEqbwjzOD9/LZOxA=
X-Received: by 2002:a05:693c:2298:b0:389:e2ab:16e2 with SMTP id 5a478bee46e88-38a9a0194bemr12923746eec.11.1797873995632;
        Mon, 21 Dec 2026 09:26:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a9a100dbfsm369623eec.8.2026.12.21.09.26.35
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1c04a487203so8457037c88.1
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797873994; x=1798478794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tENBOM24CWWQ2g14MZ2khrzA/UyglSZ2Ko5Xako2KeI=;
        b=UfxXoGEhvgxTEqwlCqBhZWaUBRGKtplVyPhZjbSr7y9pnbi4y0Z3NXMrKwdhmvGbIE
         1N0+f73VcOB6Y1l8L4PX6Fzzb3S4/q9fyJMZAMHbLK2/AE6j2yx4djWC02H3ZIu/k2nO
         sRni/GTQbG4ncg5t5i50B0Wbl+Xtusv9fUZKo=
X-Received: by 2002:a05:701a:814d:10b0:1bb:388e:31be with SMTP id a92af1059eb24-1c14e5f568bmr7570094c88.7.1797873993799;
        Mon, 21 Dec 2026 09:26:33 -0800 (PST)
X-Received: by 2002:a05:701a:814d:10b0:1bb:388e:31be with SMTP id a92af1059eb24-1c14e5f568bmr7570052c88.7.1797873993088;
        Mon, 21 Dec 2026 09:26:33 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:32 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 05/12] scsi: megaraid_sas: clamp firmware sense length before copying to sense_buffer
Date: Tue, 22 Dec 2026 07:04:53 +0530
Message-ID: <20261222013500.1464892-6-sweeti.vandure@broadcom.com>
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

Firmware-reported sense data is copied into the SCSI sense buffer
using the firmware-supplied length without clamping it to the buffer
size, so an oversized length overflows the buffer.

Clamp the copy length to the sense buffer size.

Fixes: c4a3e0a529ab ("[SCSI] MegaRAID SAS RAID: new driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 17fbfacd68db..387eabe875a1 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -3690,7 +3690,8 @@ megasas_complete_cmd(struct megasas_instance *instance, struct megasas_cmd *cmd,
 				memset(cmd->scmd->sense_buffer, 0,
 				       SCSI_SENSE_BUFFERSIZE);
 				memcpy(cmd->scmd->sense_buffer, cmd->sense,
-				       hdr->sense_len);
+				       min_t(u8, hdr->sense_len,
+					     SCSI_SENSE_BUFFERSIZE));
 			}
 
 			break;
