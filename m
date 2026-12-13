Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203114;
	b=FIFTOnoJEbKLC0ExC2enzYSOiQTWjHYPJcuxENDBFF7wuuWyQ/8cvYnOAPqdti+F0aFS
	 ohCcpE8JBK8lB4KEAeaFZiWEsp0Txr6H1z6V8NsxYPnLVIurH+mL2XO0C/DvqhcQpHojn
	 B9ZKVlHTwAPPyGLJL2v4XqRqL1zrjeWDXV/zEjU/5ZR3mG4EgzRHrucAW5oGlWFltJ9IP
	 YzPQfLVNf0H6aksVcUyHCSH+pzWcW9lGGJGlOsGniDF4vIitE9jnNHsrKgeB1FpGZl8z8
	 TNGNHgjhcmqkjRk/RRHyKaV+swLNFqk1h0ghBz/sU7ii9auOEPIKTeZjk4aPRZNHUMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zq/xoEMP9pTKqviGUpBrR53cqFRyLLjLB0KgGQJnpz0=;
	b=Ray4yI6v63lgGLtgmsvUj//Yxd/otbWZvWdXnvWTZmxSjVkQTWXn76X1RayPzmJ1ZFaO
	 QOd/BUl9LJuhcQDR9+1pGpuPU0ZZffIuCauiJwY4Ols6cbx9dvrYmwcQPzdRHtmhatCmi
	 YZMYKZGpq/+XXe4SpoeMSjLRwaxvYoB2FOvGMkHPYfm2lY3t1CNWaw+grA0TkFYeXK5zL
	 MYOPv6Y5Qb6R/Xxq0gZkj/C/L6VZGNWjkZoILF2C1REIOuwlJEuBGH7PGs+iKZkZd8OLS
	 2CMde4+cd173PWxfJ7MK4X2BlMGHj6xGWgmYvzkj9G8TPuxKKTkFFky94qve+btGjYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWoizHvm;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C043606A32E
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C043606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWoizHvm
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7169995eec.0
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203113; x=1797807913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zq/xoEMP9pTKqviGUpBrR53cqFRyLLjLB0KgGQJnpz0=;
        b=iWoizHvmoekjzSVPr+2cfuA6o9eTdZz5LNs0nfsxnaND0zkdxCaWr+qjOIm13TSRkf
         KAypQwhmCZs8R8MR/jTtR2bLLhq1S8LfM0HN6XeZ+SgldOVCxFYH32JKcniZBIUNDaWF
         V6ID3THG006/Kn8fCXpXvP1Xqir2ZFZMkyWVENdPkVOSGLnFIxw9QjdZ59T54VqZtzyA
         /znYRjtqMr5Efd/DZ+KLA0+I4bil8VMLaRZJMEW6nkjaQzsBv+pIqx49j8HJWmMLYCUx
         ZTKbLWaHo7arW9r437dPeFgu1iBPqJItWnyximrmR/5NQzs46EXRH8CVXt+Lz3PrOfI/
         JcHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203113; x=1797807913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zq/xoEMP9pTKqviGUpBrR53cqFRyLLjLB0KgGQJnpz0=;
        b=FIIdPgPZLskEOz3++AhrjzVTFCGFGAzahKf1A9O5ED2+ZQQpE6l99Q3apo3kqglHLp
         kgizPJ3cnxTylyqkllBeHJavg7vv1QmFFeua8fjOJd6i4InNvc4KrOjiMQzsEPJH5PtN
         qrjQDqUidlQP/mGr2FDMsy10/9VcJG8J/Jtqkg/21stN0+C323osb6+Ia1WimjEjZNeZ
         3bakjOwMqdiHkPIQW1ksoY60yDNgDgO4ZuwKYUafv7l7ICiuNxtd6107H+lfx+sHfmfp
         w7MfatKOCVGOtaUHZ8hTCoOJ3Efoosg+En3OAfPrnTc5hnuTZnVpqDvbieAEYX5OJ5dJ
         +mwg==
X-Gm-Message-State: AB4q+uFwRJZggoBhyzDGByIeWHliq7jSXebTkVonQdZ6Qy4BH3r4Kgni
	E33y8goJPxdbRPf9CA6bQqbl7vj5dFzVra4aw3bUZ0IHdq3wwZz0+vYO9wsUkw==
X-Gm-Gg: AZFdTZeJJwmKhAbicOB5sJj+P6EVUUbgsySkYb36crpQwLfqU1++DNWqvVgXigznMem
	H9e9txG2m7oLQIyeh/Py2T/TCQocmoSkcsiLQgdGwdYd2qjAuxMRkbiGmIYAQk9pmMLqW2gorm5
	gEUPV9u+Qu/25ZUZi9BP474fD+vdcCpxf9XABuY+fgCC7ShGFioeC1L6xRIP/sIrES7kJrcy5oW
	j/F3GsksAV2BM9PMEs39Rf2Iedr40txo2xz5QfR57GpyRsFDKbUeN1o8ADZ3PfmQZ0F4v56SfA/
	3N5nPFX1I719vpnC2KkWu4gPpaYywCfwTXOhIZ1zvTkxK63lajJdzL5Kcxbz30YyLLWkD9KGd8+
	oMgs12Y1vK+bQ3Onys4U4lv1LJBq9AwengStYaACqyj+GpRdq6fPrGLXIIMhBDnqvh/g0K46oj4
	dziR1G9ecrJ0BeDu219CFSveBcy4mPjnMiXD2hKedv01/xFnm7v+y0E2BwTYIh4KtTgDhjvAs+K
	vU1rTUTIvzgMZE95pZhqhUt3vaSijvHM2qaqVrrykkyaPyHWnNkI1M0ExckrLdOJBEnRtCS9BLy
	lJu/bP2Jt6BW1JC6su1xtnQJUBPl9Z9ERaCVa1Xy43Bfh5H3m8fZWOuLH8Vprhbw6RPEU0GD15R
	n9Lxw/4eDmsQ6
X-Received: by 2002:a05:7300:7f9f:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-389fc953100mr5593948eec.25.1797203113241;
        Sun, 13 Dec 2026 15:05:13 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.12
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:12 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH 01/16] lpfc: Prevent premature fabric controller node release in dev-loss
Date: Sun, 13 Dec 2026 15:30:07 -0800
Message-Id: <20261213233022.89178-2-nkirkland2304@gmail.com>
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

	The completion status of SCR or RDF ELS commands should not
	cause node reference count leakage. Do not decrement the
	node reference count based on SCR or RDF completion status.

Fixes: 0b8b15a0b74d ("scsi: lpfc: Modify kref handling for Fabric Controller ndlps")

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
Cc: stable@vger.kernel.org
---
 drivers/scsi/lpfc/lpfc_els.c | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
index 804aa7509b69..cb3c59ef4158 100644
--- a/drivers/scsi/lpfc/lpfc_els.c
+++ b/drivers/scsi/lpfc/lpfc_els.c
@@ -3489,15 +3489,6 @@ lpfc_cmpl_els_disc_cmd(struct lpfc_hba *phba, struct lpfc_iocbq *cmdiocb,
 		lpfc_printf_vlog(vport, KERN_WARNING, LOG_ELS | LOG_CGN_MGMT,
 				 "4203 ELS cmd x%x error: x%x x%X\n", cmd,
 				 ulp_status, ulp_word4);
-
-		/* In the case where the ELS cmd completes with an error and
-		 * the node does not have RPI registered, the node is
-		 * outstanding and should put its initial reference.
-		 */
-		if ((cmd == ELS_CMD_SCR || cmd == ELS_CMD_RDF) &&
-		    !(ndlp->fc4_xpt_flags & SCSI_XPT_REGD) &&
-		    !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag))
-			lpfc_nlp_put(ndlp);
 		goto out;
 	}
 
-- 
2.38.0

