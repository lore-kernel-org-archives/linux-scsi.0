Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873992;
	b=askzqYjnPVdncil4DxtaLaIql2djoRRy8P5Kh3luXq8vihXSHqSCcVz1eWF3kJCSqUIS
	 KN1s5xOMsmHJn5wxPEp20nF5SItV+4UGQSsXGjFmhM/friyBHlY138+17+aqRmFhGjl5J
	 M1cq5HRgKmSCpnoFQTHT4Sf6g4zawhN/OMOEZl48fLSB0mdw1uEJms/I4wJnR10umu9OU
	 smeVLdJOABYf3D1NRcCbXORe76iYY00Il2db3P3IQRHpGv26dcAdquRpFvMuYNq2TLFYN
	 YpshjNjUBhwfyex/GLjqnEnH+lc+Jfi8KPn02r+dVcjSV3Gu72I/ZlQMCC2ok032D5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873992;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=UwlwCsWwvA5sLrTF20xxfQh9NliDO2HZV4GQMOc2hyM=;
	b=5Hkv0lzDNxBRCIGtWD2k5yO3ch0eSMZQ+PwjLNd9oj4cYfX2iBY/URqY7AhuorWDr1M1
	 vExz90QI6oRukAzWTcIHjnoKGoEeAqQ1X7nCFCwFoWZG4c8YZzm+jr+NWYjeeuHhzA3im
	 G84PqSXTvWB5pUYfLWZE8xjPvmdmTYK9QEAKIZcULR1eSNPpA4P1oOb/WP/fuVbJzcJzf
	 BefDXJnQ+PP1+PT77qzphj5SBdtpxIS5yp6lwj8k9yCdmVGS6uLJbECW8p297ItJqOP/7
	 4BMUgXv+Zm3gmsMv/1Ut3IBDafNOV633t4rvtnNHzGm9sOdyPhOCnSkL37r3RxsP9Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XucuILI4;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB87460D51C7
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 17:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB87460D51C7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XucuILI4
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8e647b688a3so224119b3a.0
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873991; x=1798478791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UwlwCsWwvA5sLrTF20xxfQh9NliDO2HZV4GQMOc2hyM=;
        b=yp7nBUfDSR6wmf9zQJG/AXksYWFUfxfdhE9KUXI2Z/HGyctdppyWK3lR2oa7wdoX7T
         r1zJJ09MCmjkkOzsWn+WpL2siy9eDDQsVdlaxrpz4PA1T51ObxfO9TrHLZ7pm39oym/3
         DDnnkQTFGVTFO5hL2Oww5UJR2mYhPoonxCh97GZlY0dKdOeA5T/9amd14fU2sp8aidI3
         IpIiuojpWsuN/oIKuzSCSZH0nDZXJxD2/Vk47DDRfgV9/lpZCiWy7wW7Gg1OTjMUX0T8
         BTYaWS9JpuTFzx4qyk79teNGATEWSAZ4DEGuBu3sajcwEVuvHR06D6uwseGP2M58OApK
         hMag==
X-Gm-Message-State: AB4q+uGZMyc7+YAB3tpIwoTLX6eTOK1AU5d4WhkDWJ2v/s71e1DTbwcZ
	bA9L+WVuq1boApgI5ozi9Kliae/DBrPpa4t+fs8v1UjpX5cJKyv/dsDji/LRrH9DNynIjuk4O/8
	UK8eieUraGdMoQNlQtLKp+qubBPsrjK+k/pONp2gOlyGjK2fJnlI9n1OyoQi5gJeuU8aZAGYQSm
	VG6MIwwiD2ya5U+8gx1JG5EnJib/0RpSkrESnd4Z0NuL1v6pDOGLZ78+5C6x/WQ8B+IHdGN1Aw7
	Qo5i/JpL7BObKSOzlk=
X-Gm-Gg: AZFdTZc7LEf33b1CQrX2mE1G865DnZ1MwiMsdMffcP/xUAKwpWemt3FdcX2LEarCkca
	NBSfUWWnMI6F6WBzugPB7uIGCVFZO8ecq+vDQ98+dTM6agn5XGD1Nq8SsyMClQXI8HT7UApIPfW
	lgjKEIPAmBFCddhHmLa01W1TtwGBrxfe9k3+VmRrKaS2tWwI0a5EI1TYGb+vXLB0X64D0EFrIUo
	XGuZT4kwgBP3A5fbMM/Is9mFLmscz59ahzTJcGW/BTc7ysYl+5YyPKrSVeYI36AvIsmMfqkfDw/
	fkqDcDC80D+F01Y12gWv/ha+UY91acHZ7tygQE0Tuo+/L9Fa1/YkIf6gG4IOoFRRi5t3p8ni5HD
	ciGZtsPxhasj04QxKTIJN59jOuwbkgHmhwj3Ldewl5WiRaQU0fWzXhitGjcJdFd1CKNr2n97h4n
	SnTedDbRcUcmxJ6GFGNIDOl6QOZMVHDLP1Xba0VNlHL5K4JweD
X-Received: by 2002:a17:90b:4c8b:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3bbad9cb9f8mr378937a91.6.1797873990918;
        Mon, 21 Dec 2026 09:26:30 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b090ce67sm4756796a91.1.2026.12.21.09.26.30
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:30 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3425098ae4bso444666eec.0
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797873989; x=1798478789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UwlwCsWwvA5sLrTF20xxfQh9NliDO2HZV4GQMOc2hyM=;
        b=XucuILI4BkW252Wir6h9JizG2jdhg3aFMsk5diCt++ayq8DmNzcBd1OjkbXeVJQkvh
         GJSOR0BrOPXfThdbSTV89yzX7zulYJTyQGfRCF5bea3AjfjDeZcYFHPYe6EaETuQjVBv
         ZK16DmrxTwaigBSIyU/eXrLkcYdSHuDBVuQlg=
X-Received: by 2002:a05:7023:c9e2:20b0:1c5:f60c:f87d with SMTP id a92af1059eb24-1c8b6996d15mr558255c88.11.1797873989478;
        Mon, 21 Dec 2026 09:26:29 -0800 (PST)
X-Received: by 2002:a05:7023:c9e2:20b0:1c5:f60c:f87d with SMTP id a92af1059eb24-1c8b6996d15mr558186c88.11.1797873988623;
        Mon, 21 Dec 2026 09:26:28 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:28 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 04/12] scsi: megaraid_sas: clamp SR-IOV VF affiliation memcpy to buffer size
Date: Tue, 22 Dec 2026 07:04:52 +0530
Message-ID: <20261222013500.1464892-5-sweeti.vandure@broadcom.com>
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

The SR-IOV VF affiliation response is copied into a fixed-size buffer
using a firmware-supplied size field without checking it against the
buffer's capacity, so an oversized report overflows the buffer.

Clamp the copy length to the buffer size.

Fixes: 229fe47cd046 ("[SCSI] megaraid_sas: Add Dell PowerEdge VRTX SR-IOV VF support")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 78428929db23..17fbfacd68db 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -2627,10 +2627,13 @@ static int megasas_get_ld_vf_affiliation_12(struct megasas_instance *instance,
 	}
 out:
 	if (doscan) {
+		u32 copy_sz = min_t(u32, new_affiliation->size,
+				(MAX_LOGICAL_DRIVES + 1) *
+				sizeof(struct MR_LD_VF_AFFILIATION));
+
 		dev_warn(&instance->pdev->dev, "SR-IOV: Got new LD/VF "
 		       "affiliation for scsi%d\n", instance->host->host_no);
-		memcpy(instance->vf_affiliation, new_affiliation,
-		       new_affiliation->size);
+		memcpy(instance->vf_affiliation, new_affiliation, copy_sz);
 		retval = 1;
 	}
 
