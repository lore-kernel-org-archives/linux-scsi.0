Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126227;
	b=WzYWRVsv3QTbk8ZFt1vaXE4jY26M4OUo4+zRJY0SN/IGKkmtj11iJh1h669cLIqzK5lZ
	 mDNX3O5XqOzWH1x6Z7NlYSRFU06GB+exeTmWYd/eo5wHrkEOTcd8Tkg893PlsV5S0Qca+
	 BJmN4lqvuOF6zz/nFFFLTDWpjJgzw7Crx8MMzckR10wPx8lPP2AJVHxROFEgk7ATXbX5B
	 Rd4NLresqB/jBV8m5JrPZZepZqR+M6mI4TdWN6C9ZLUIwEUV3r8HxP7XaS/nelszmK4kd
	 W50M1UAQJUeQLLO8vcpbfybkSVcT66eEqzT/b26SkT6yeqabAsGHkU2X1rqGIop5Qpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+AmWG/nkJFQMqRXVErHf51xQZ//REbWJtUlaDXWUFdk=;
	b=BX01gh5Iv7FhQvDzYPW0vA3jwWFF1b+pVLrjCGl2v9kJWsCbYUkH7COhcEs5aL5sjEbR
	 Vy8XMaaQF3ku7FynlhpzDqb1uCy5RA0UC1LPlLMXsMfEZmRGdBn+DG5pBq4kO5upNWsTI
	 thI7RyHJVlguHrvSVxaPAafsDgUwnSlk+un9cKxGM66V2Eee6reomxRfP+Ogk5mH/Ol9+
	 K2DQWQAdGGyhD0i8azwEyBpP5NfOxuIHm7wVUQ/CQwfByOnJF9l8WC/6nm7uHwDlU1CEm
	 kOaCFvcHrlHuLiZzXsVwYISdQNvRpeFmz/lBeXF54Smqhh96/kYLiC7aVhvVFcW+dKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XT4Lt/uG";
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD42606A31F
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 15:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XT4Lt/uG
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71cb9ffaa52so310733eaf.1
        for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 07:30:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126226; x=1798731026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+AmWG/nkJFQMqRXVErHf51xQZ//REbWJtUlaDXWUFdk=;
        b=XT4Lt/uG+K9B9A06KeqRT9I+oUyf9xOH81rjVAGTx/RiVix45EDohyCEPfcKbYxP79
         Vl5q4XM66GwuqlGr3lZfsHp3D3pmqr/mhIOHP2Dumsi1GsGK1gcRMTx1dRQzfdRSxdKY
         tpB7AP680Smuaygi2/WVQOR4sK0JiP6RIh/V5MD2loxnJxJKeK8RCcGKgycusO0wm8N8
         8kzXMjf6WW7iC9wb9gyCBoylM9sFx0pLmzwBhi293p/N95Ka8Js0+bHwgWwW2rpMoG6J
         fgJKvBdZhQ90gq+LLZGiGAKUqovrK+2BHAsZ7N/9Mh9lRufBb40obKNafJFkQtMtl6SL
         +rMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126226; x=1798731026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+AmWG/nkJFQMqRXVErHf51xQZ//REbWJtUlaDXWUFdk=;
        b=RCuXEAB31oOR2bijMpQgLFoiQz+iVLfY7Ip7REM1ozUdn5OYw3HeKVZqrXhQyS21eP
         AH0yPIpuNAIO0njJh09zop2rjzwk06uz1y5GhAPuL0qoHc20m18ZtTlvBwJ0LqjwRIFZ
         PnBp4xtzv1SDRDapekN+tlWwIrOPaEp4c8rklVB77Gp45RDJsigKqZfcj+3w0wL54A+2
         j0ft56g8DTk3g9rVy9JMd6OtQxz2bOIpcadl4/kQ+m/SXEbCU/+N5J1ZRLF2EtkOkbbD
         ZQ4EqydpAFYX6rglA60zuIr0nV9bvszJFWFEbT0TyWT0o3FV5qtGTqGYwIWnjdzFu5Be
         TIUw==
X-Forwarded-Encrypted: i=1; AL+hErHvYZitC5FDMjQ9AvSvpCs/aCJ3QQYLXbywaXMjcIJyykgcOQiPePgziGh2OfgFUZtW9Zaq1znWYDuF@vger.kernel.org
X-Gm-Message-State: AB4q+uG+4jorrjNjp9bu8leTjpFsQxb4ZAlSSIsjdAcnAP7/hHPYSC4j
	mtZSgq2RRSNhcD2TKPWW7b1Ovg/pQLR3vw/8DMO4ihV1WHHE15GqIM3S
X-Gm-Gg: AZFdTZdHNoXscnICTUYpd3/n8U9N4agP98Z0oXvdB0lopaqdL5sginGShiFa11i4tIV
	DFT593KLPfqsJx936hcdC20qD9eFyLgxVKiUVBZZRgcyWYQ7aFlx0lO2jxow62KMObfNW/OOErH
	Fy/mY2kNuBgxMIoBFU24wu8+PbLhSkRkqyVnkNHfyqw1mLmTUc+w28E/AfqEj6y8wT3ETIPMR+8
	x647RIJvhk1Uzl9zCCz0COXDwr4csH2yMBLlEYzTZDxpJRDRHJsQ3KHJwWON4G4JNJZjgaNbPl9
	QszrT5bFdRoaZ1/PSVuQGDmfC3kiiM+4Wy5xm3FmrM8VPQ+lwm3SCHkO3KZ9twGFPsX4rwK6x6h
	iVFcqQPIunGkJhvi1jAmDSJpY4jaipw4UwcnZAFDxddLwUOyN1NlIKziM1pvseCOSyl/a7gdOB/
	fu3Gl0T3sPeAJvaXI2v+Ti/oDSSMbCm5p2vHPukH+cvqirCP32+kuWnnF5EK63Iuc9nmC6O79wE
	K30MFvdDV701/aMfBXdmh4vqsfzEsp+rpRi6ko1pUWOZ/ZCPzEhfKg8YpfiHMYZ93upMJ4L6NC2
	QldMc+tgS0dUeNzG2qZD+N0mpiSRL1/7aBt7FWFI9wbyIrhw0zgltdolHAh0aAc2C8TL38gsQ4M
	n5EyBCcc=
X-Received: by 2002:a05:6820:a0a:b0:724:986:6018 with SMTP id 006d021491bc7-73ac7113c06mr6976841eaf.58.1798126225819;
        Thu, 24 Dec 2026 07:30:25 -0800 (PST)
Received: from fedora (c-76-142-242-58.hsd1.tx.comcast.net. [76.142.242.58])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm12482817eaf.7.2026.12.24.07.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:30:25 -0800 (PST)
From: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
To: Dongdong Hao <doubled@leap-io-kernel.com>
Cc: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
Subject: [PATCH] scsi: leapraid: don't warn on a task management request from user space
Date: Thu, 24 Dec 2026 09:29:47 -0600
Message-ID: <20261224152947.580581-1-hmjm081106@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The func field of the request is copied from user space by the ioctl
handler, so WARN_ON() here can be triggered by any caller that is able
to open the device. A WARN_ON() is meant for kernel bugs, not for bad
input, and it panics the machine when panic_on_warn is set.

Drop the WARN_ON() and keep rejecting the request with -EINVAL.

Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
---
 drivers/scsi/leapraid/leapraid_app.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/leapraid/leapraid_app.c b/drivers/scsi/leapraid/leapraid_app.c
index 84eef50947ae..1885e0cf0813 100644
--- a/drivers/scsi/leapraid/leapraid_app.c
+++ b/drivers/scsi/leapraid/leapraid_app.c
@@ -365,7 +365,7 @@ static int leapraid_ctl_do_command(struct leapraid_adapter *adapter,
 		}
 	}
 
-	if (WARN_ON(ctl_sp_mpi_req->func == LEAPRAID_FUNC_SCSI_TMF)) {
+	if (ctl_sp_mpi_req->func == LEAPRAID_FUNC_SCSI_TMF) {
 		rc = -EINVAL;
 		goto out_cleanup;
 	}
-- 
2.56.1

