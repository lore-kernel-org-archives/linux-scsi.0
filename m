Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972371;
	b=i1fNxM1VGOyvv38vFQfwOuJ5FLTm/x9voj5Atz9pTERkn1V75QtxqNCd7Xnbfazq/Qhq
	 DFhBm4k56gHocEJgN42PlszGlfP+5eiQ8mjyWfFIKw/XXVZocJmSNcBgB6MHDTRoGl2Cr
	 EPQloyoOe00Aid7mNWul0A32ErQT7uxlmC6LBojniWN7+SPNYZOX/5uu6HKKcPffA38QP
	 9S84V4LFZ56nPxBK0y+GyhubLrfIcCtQNJaeuxc8bLGMD89ZBHlWzFx5dwqIs9GGenfDl
	 p/HKHcUb/uppBf5ENG9Gd3O/hJF17BQNc9ObR097a2RFkQw6lho2gYNr3Lvb/9WiiVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GGFT+PcBeERqDoIPoRg3e+Cc/mpSPYWvBNzKzdeINOI=;
	b=lUUrPpN3If5a77Kq4BttpArtnF3NoamXGONaHiDJHgDxA+hXv07x6/m322fmqJjzXe5Q
	 iDi55CDMWvcYJbO9UhAkuFfrnF+gIaPO937IeCSZ/sk2/72Z0QRhnYsVBLrQfpXnc69uf
	 A9gxzSMpz6MkkOtGyBHN50nkOmcqwmnVfG92yTQhf5EWwcdxsqMm4FT0lP0ZXa2/DI9n9
	 tslBMJr33CCNKugO09AQxBMhse/PoWa64jH0H4RHthHh73v2O7tlvggkOqjWN/ew5Kzzy
	 p1VEKxBuJIXHnTWbpinnPX+WThXDmU+7YB4CtdLcIIotuUP7fkprslrbaP2dMttLpvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ijnDQT/n";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE409606A334
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 20:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE409606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijnDQT/n
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so915203a91.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972370; x=1798577170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GGFT+PcBeERqDoIPoRg3e+Cc/mpSPYWvBNzKzdeINOI=;
        b=ijnDQT/nbcl6oiU3K+zWpXCAnsUnliw4C4QrNtjm2Xj6z69Jh45fGTChmx2BQOwUcH
         n+arcXRi0kKyY1bZtp+VJ7arCVTMXUtRA03vx0jhGF/wEmTLZY4XsntYX8IlP/Fm6rho
         EjqJM+JSyPRzjHhDyfWi9gVPq3I/QbKP4fwpYJjoxcD2xEXzQKmPXuex+MQ6yptbqVnW
         PYemxxeenJlOknchVOKC6YZf/P1mFsivI4gyX3/kRBsaVROzExnA/Dw/xUsX8eGbIs2f
         cldMzSAg6WhohyT/1FnWTEtGqWUGJz3fKZlpPiVsh6XWFX8E6zv+slXIVd49LSy8QWOV
         AZZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972370; x=1798577170;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GGFT+PcBeERqDoIPoRg3e+Cc/mpSPYWvBNzKzdeINOI=;
        b=mDKQ6HGtjypdAAU/P9Am14sux7WKS59cAB7mOMFLpas89UWGGstXLLleVsUC+Td0DT
         ggWBq9umQkvnmubwD6UiipIwo7L1YyBmhXmlKi6Aa6kMdZi4Tj+lgXV5CaAswvDZHsS1
         UFD/hdHj9nRxfrsdWTBJEPKVZ01iYwFzS/smTsc+dnrLrESeUfb8y2lDfmNNtQXwq+aO
         sRo0ISSfkBbRYCqj+/iEhVeZZUW63Ey29K42+fZMc+yfhLVw4UTLEPNCNVHnJLZnRErW
         Tb2zi5vuPENr2nGXt182lMidoaUi7yy8O4AoNNplpXnF5mkYMqssbqKkxthby13YJlu9
         V/NQ==
X-Forwarded-Encrypted: i=1; AL+hErEdua9mT20xnF3Mz2n54b7TsHgbvMd7kykhpyEyBlAXnblT0PjB4SrBvJ/q9C6PLob5FXgWSrZFOrRx@vger.kernel.org
X-Gm-Message-State: AB4q+uG+09lXq0kTk84HAPJTa/oM2zv4QBgAGSJWMgLS7irFYJ91tq77
	5pv1/2HxI/iiVAoxz5RR2mQkSTcyNWsV2d8tGMFkaN0xoTt/9WCgwKwDbD+6yRaCVJnV1A==
X-Gm-Gg: AZFdTZcxs4P8Gz7YlDVV7MlXsW40X8wCJX573f22ESfaA7urlwP4gt+JvFCSNA3glIa
	g5nyeQZfCeODq2Fs9DJ3mjqxPuy8mq1wG0yOkG9CYAVc1Xi7gxlbkXD0sqNrB+rNB/+WIMKCZyQ
	ZEM997ZzQmz6ufe1JQ8mTKPJkaFxhCb+aHkIKAH6OsLx2XF8SwCgCBW7thjjY+9IFs+riA74yfX
	GHBcJ8lhnvVJhMK7/tjPsIfIQCZ6ifHCB7btoZdlhfrk+6SOq4xqBxw86UQzWLvo1pQCW0kC5q1
	snKQWE2B+fRzQRdnduMzHntjIGCQFHZSn8BnGsuHrjzkekETVAe4cAypXwRkrwh3tFmPC/ge+J3
	OD+m7N8aBSX4ANUPbc4Aa26iTorhIPj9Zc52vDoDEIQScOmk2WOP6rhDgXHpM1fGhacS/hE1DyM
	qTm6lLMF2u5Tw5WK+fMFHPoUndR85Nl6h+U7AK2u70NuE+3ou9o8eySy8CW0AT0YONPgc5B9RWu
	g80B+djGpvt1XLYvyjya8z4seCNqT/vUAZvmMaKkXY/DV+uhp/8J7sPAF1v7okl09ggaryH8Dst
	HpW4rf2cxIq7wsEWCaqBTX2CgXklYFHa4YJxAoktdCWs8KL3TgL0x3Tdugf/NNAbT6DBs+fXVPj
	jNd3sMYJUI0it0Sow7+tBkbwDdjFv2k0ywYuqb98=
X-Received: by 2002:a17:90b:5590:b0:3bb:88b7:ff74 with SMTP id 98e67ed59e1d1-3bbbaead447mr2088417a91.4.1797972370291;
        Tue, 22 Dec 2026 12:46:10 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm17271962a91.12.2026.12.22.12.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:46:09 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 1/3] scsi: target: core: Report INSUFFICIENT REGISTRATION RESOURCES sense
Date: Tue, 22 Dec 2026 17:45:06 -0300
Message-ID: <3a55c949-fc4d-4059-bcb1-0e1299eb3858@gmail.com>
In-Reply-To: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
References: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 79dd6f2fd170 ("target: add sense code INSUFFICIENT REGISTRATION
RESOURCES") made the PERSISTENT RESERVE OUT registration paths return
TCM_INSUFFICIENT_REGISTRATION_RESOURCES and added an entry for it to
sense_info_table[] (ILLEGAL REQUEST, ASC/ASCQ 55h/04h), but it did not
add the new reason to the switch in transport_generic_request_failure().

The reason therefore takes the default branch, which logs "Unknown
transport error for CDB 0x5f: 29" and replaces it with
TCM_UNSUPPORTED_SCSI_OPCODE. A REGISTER, REGISTER AND IGNORE EXISTING
KEY or REGISTER AND MOVE that fails for lack of resources completes with
ILLEGAL REQUEST / INVALID COMMAND OPERATION CODE, telling the initiator
that PERSISTENT RESERVE OUT is not supported at all. Before that commit
these paths returned reasons that were in the switch.

Add the reason to the list of sense reasons that are sent as is.

Fixes: 79dd6f2fd170 ("target: add sense code INSUFFICIENT REGISTRATION RESOURCES")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_transport.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343b..1d83388953 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -2129,6 +2129,7 @@ void transport_generic_request_failure(struct se_cmd *cmd,
 	case TCM_ALUA_TG_PT_UNAVAILABLE:
 	case TCM_ALUA_STATE_TRANSITION:
 	case TCM_ALUA_OFFLINE:
+	case TCM_INSUFFICIENT_REGISTRATION_RESOURCES:
 		break;
 	case TCM_OUT_OF_RESOURCES:
 		cmd->scsi_status = SAM_STAT_TASK_SET_FULL;
-- 
2.55.0

