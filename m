Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203129;
	b=rZyRYBrWiBoEpVk+/wTiIJ4tB/sbC/dnlZQNOnzTxd0FcbD7BfftiuJMkAVBXF2BqXe6
	 uq0maqj2NHuaBKztXllKoj3nn6p+FWyBwjaI78OgWCD1tc8v21vNJnTums19AKiURz5ew
	 FI36udZ5hztIZJ5U6ube86+vlbXOmrPEGLrqH3f2FK7i/IMeJc3dxqgzurFUe6m3mF2Lh
	 nVnzfpBr3DktqiYn9xSPJxL3pFaa5UtRqO/uqwtI0qyv9e884nZWejPqLUkiK/EX9EYvn
	 UbXgTaCndBDSn2DxBzfN/dlSZfR6++crolB1sbQo5KyRrHJHYQi31B5Gn3f2YsPRZiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XbV5AAzocFUoXqtXCQb75lIV7fD+MCjSLeYfYwoKI0A=;
	b=MpJBeVW9evqvTOeD/hJ0ie1WsV9jKaxN5Wx5wZEueM3G6+8FWWz09rb8iL+86wV52run
	 W9+h6ceJ0aOTZx6kj3Kw8GpOKTs6EejzoQ85wgWW/OBpPHoPc64JwKjvvFQbn33ecepUC
	 CelWZewNJVNyiEIeFdKNuqKhKnapLNVV9cpXMdrZoHRN5c4O4MrL81kmUiVV0fOZLpZcp
	 aQqGutbyTwtpoUusvy6+xjQggIrl0NNuI++7oeQnoZF5Y+Ut5x/NzhFkqMcSfmvf5qBlM
	 4LSqCgUihBL1+nTVy6za3cMERsrHmdSPH+0SAelnPbocWBt1dKQxR1u/UK/+8QlpwnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qK8/BLRz";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95969606A31D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95969606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qK8/BLRz
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3869f03af6aso3127262eec.1
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203129; x=1797807929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XbV5AAzocFUoXqtXCQb75lIV7fD+MCjSLeYfYwoKI0A=;
        b=qK8/BLRzmPGLZ3PglhHbh1bvbbz9823AWdT3dkn6Vr0pDld+rWrLN6STw/AExvmlEz
         xHAucv63ga16VZP0lxq9IVe2cXuuBwv4BMUAnqUQPyeBl1UCeO9feor2+mNuSChNuwu/
         jsKYYiRl/GB9UwV7KY9v1uANkGN7jJ33ELsJdbyPHXfplxcMCMf7BP5vfyqlopXvhcLZ
         46zlQOq/udSt9p+54aOWZf+YJ+2T+cpPxp8TST58m3yecelA3s2rywG1GVt9dy+70fXt
         fekIRqzYivW2ZPpv1XISwPHil92J3ZkMl5TnIu+NrppbHqTXP3+HHCdrwIWTD458jRjo
         6+Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203129; x=1797807929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XbV5AAzocFUoXqtXCQb75lIV7fD+MCjSLeYfYwoKI0A=;
        b=Fmhs9+yT0vbNBhYvsNgg5TPfpyCzubXSAUHfPd2/arkCI+ZpMQQ6aiWxppQfVqDd24
         Uok8/jam8QYNGbpsW1I5r2Cv2rbBml51ztqz1c8sdJy402XiCsrqlaS50QoJ/MzBGrRB
         Xirpbu1JLDCikxrQPZCZa/wvDe9Gih5VZ7LJYByHN4rqyu4sQ5d+RQMJLVkYWsBktR9m
         Rnz55uYaP1E7XIqGcgFGsC4MFVX/Lj4i7V9KYRUpcRJqdwMDsqXtpjV6rfgeZu7ePt7g
         od6z78TbDrc06gkr+guE8kx4tKMpK0tBHVs0Gp/zsVkMO79dSsDt+Y9a2bDVqTZx9FrD
         GdAw==
X-Gm-Message-State: AB4q+uFUcU2esvTSvtkNZYcTyRiTB8cTzxLfXftigSSRcMkTswi6GX76
	BloFlzMAoTT1makiEHYhzOKj0GTlM94W8+7D7lhtdSRyioO2Stt3hvRwzHi7lQ==
X-Gm-Gg: AZFdTZcrbmys72V73ZK1gXrRTZC73cgvVO9eiYB0hLtxrIaf3kI6/u4RlWBfuTb4meh
	1QcobECllNsROVkmF84MgAFD+I3Ge3PXREto6TIiymkVPEOySscKadj+W35QSUb4kQLBIPZk/rx
	RLkbVxdw+HA2bUJfx9WYJaJ11qNaXy9gzUa2uKui2GLT9c3KbyTbR/daQ0kIj/eW9SW13IsFOjx
	JJEagh1ak6b4wJVJPFP2tUSTRF16paGIupnleoDbRR8iumDzlh/EkfyLUikLp0ZlZ5H+er0LkPE
	z92/eCm/OfWl5om8JHcV4QBAHceGtSDy0kW6QIVSOFKADXfp1THKb03i96w+dLcgDLU5WGIbw8L
	vHiYTE28L9UpzS6Cx0Rxu5N5pQR/eUB/FmesaezxCtO8MYM0rmoIPlxaEhSx4xRuHOPkt5T8a9l
	pRT0HBMjRxMt8jPfr79hXYUciFTT/OJcBdjuwFmY9lwHwnkZSoPm3M6h49iMP341u3skzTfKEZU
	sNTuFWEfaDH/VSovAQ9rfKgC2G+P6WzPXneRx2JyWnL98ILdmY/ZwkaNBq67l1XmlONBRtOc11I
	+BPjK1URY5vdXiJw0CYyHQ+a/3xgte0GZBhTKLk0Qomj2Ya7JHdRkY/NUqobGZ8JJkPAOAE9zFJ
	+4RxKLS+KMmiK
X-Received: by 2002:a05:7300:190c:b0:385:5ea7:73f with SMTP id 5a478bee46e88-389f4c1c5b2mr7747725eec.7.1797203128476;
        Sun, 13 Dec 2026 15:05:28 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.27
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:28 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 16/16] lpfc: Update lpfc version to 15.0.0.2
Date: Sun, 13 Dec 2026 15:30:22 -0800
Message-Id: <20261213233022.89178-17-nkirkland2304@gmail.com>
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

Update lpfc version to 15.0.0.2

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
---
 drivers/scsi/lpfc/lpfc_version.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/lpfc/lpfc_version.h b/drivers/scsi/lpfc/lpfc_version.h
index 7df63d118234..2410263a7074 100644
--- a/drivers/scsi/lpfc/lpfc_version.h
+++ b/drivers/scsi/lpfc/lpfc_version.h
@@ -20,7 +20,7 @@
  * included with this package.                                     *
  *******************************************************************/
 
-#define LPFC_DRIVER_VERSION "15.0.0.1"
+#define LPFC_DRIVER_VERSION "15.0.0.2"
 #define LPFC_DRIVER_NAME		"lpfc"
 
 /* Used for SLI 2/3 */
-- 
2.38.0

