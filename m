Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203127;
	b=QXd6epebYEFQ7BsQqopolN0Mp2IsvBHQWVXvn7RF7ce6P7quyzgmR5XWkZybrNy+KjTC
	 61s9l7SjAPg553BDJvLa7YqqWY3X5kMSFZGncNKh/AMvzn/EBwupnT1+FEFIN5llDPVFg
	 /Y4FitWFkxuj5EEzSvNMxdAhsgCtkfQVaHiQVdaHHTI3XcvwOS3C4GUWKYv4hXQp9RgCM
	 zkr5nNq8BMhaO1+G1xnILPc9NL1O6oL1RYCgVt9DYk5XK5FoyuqdYOT0Gl4ueMoWXkgCB
	 2+fiIzERoA/BG1n+z0nZkCBHw5SkRq2Ol//zdvQiELlSskmeyx8iFoX3usiQHcClXPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5JHgYiv2O+SxhtE35vuUh8GCs64seHgI3lCYoBt5bbI=;
	b=AkuCUNUc3ozIk4eJWEyEM8VcDJrlJgInrX6kJ05jJ+M4meXMMl/I3leR6EIUencvySUZ
	 t7meiYiTaHk6imuFwouqu22iFqxDFbgX1c8eRPRHLn7z0fbqAlTMIMQYRAS3067+S2d93
	 PA0HY6Elp+5sNkvYj3kPWNrg3yzCvs92qbTsAG1LAJKe05lVkRp0je2dcI+k7qhpIUPpP
	 4rKcRUm6IPwR4ia3ujydZrqrX3dH58wtbjGySR88mMosNNT+DKYNDFCL0aG3WS091mIGM
	 WaGGg9qZG8lTyY9/RMecyefMChDUq5l6H7gB20csDz/6ruld2heiHTnREAprcIdkp7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnd5wwhi;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9DE606A32F
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D9DE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnd5wwhi
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso5496419c88.1
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203127; x=1797807927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5JHgYiv2O+SxhtE35vuUh8GCs64seHgI3lCYoBt5bbI=;
        b=rnd5wwhioCQAxm7UKt5yLApm2cOjXdIi6rGeOv8EgOPsYHmgCG91beQnBtA4Oaaiao
         /ZQBJeaB5tjXTBEzlNw3aNsta6MJKn110DJ+SDV8te8iu1/ASDuRo/nx/Pnj7pqYFLfv
         pV4PVlDZ6N1sre2pe8Klcz13KXdaXmgK5eKG+xJajHwanlMx4viubHvz8dUckPrMTMpH
         YY9XpPjsQ5qU+sSF0zcyZa6XZCYF6W/RjyQMpssKdNRvNnNzAFRP9NPzIJbVRTD+6fZJ
         mirC+THtjA7kLlCop2CsdiAXe9oshqD/kP2LavnWw8RvV1FBueliU+0nGxiWUk4hOz7c
         RnPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203127; x=1797807927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5JHgYiv2O+SxhtE35vuUh8GCs64seHgI3lCYoBt5bbI=;
        b=r/k6yCOrn5dbLNmuRfevWnaU16sTY0/HVhTVRbfbKlJIEK7rXpfRW+ToZCZQr1vmoH
         FX/4+hcSKh7hfRdmVr2GEdOu5EGJKd59rKIRYQn9YUXxlULt3O3u+2IaTJ5NmxRK0a3H
         aJKmyJjxhaL+iZij2PSYK5AKa5CLomVC8fsFDzAMlkXQk7FpcnVIbZ/Ah9Yf86tnqVXG
         61uBUzHWT2FvJYS+JaO5BOoQWfDomzo/hEnR7dIeiB8+tw6emxc8VUFWOuQqe982dyIX
         sLSA7B3xuecYNelTypxj++Bom053x4FKrbp6hMfTSk4Mn5mLSTUVA4/DJoAC/zoDktMK
         O0Bw==
X-Gm-Message-State: AB4q+uELip6hMV/65rF4UF6i/eWxctR9iaYluPTH3iltad1YfKv/lpxN
	Ds3I/AVeZtOn/haTMQ+WQ8NftQ0TP/iehXtQu7qCJnoGUW7d9fgp/f2rQz6PwQ==
X-Gm-Gg: AZFdTZfExOa9qnHxe/HK1C/Xf/YlkQYpuw4KLY6JOhbIvHd3gLdKgxNb2zI1VHhG4ws
	uOIdqmadeTqE0Xp2e7tLxScn0Q/3k0IaeoNq1mAInzSXJHiGDe8bCoyvMGbY8Ko0jK9p4es5E2/
	Gb5ciMRXrjb+8bNTvoEOaTDcDKj0DKAq+p4K8Ti5DLbHZFHg2/SM+NHJUTILGpOxbhj5uibazko
	OSVDMctJiyRDT4VQWO9hd3yM0tLpuS/OUqLg94xuOONoViA3MFg6gwqsjDA4SdmijO6ACAjhGm1
	1WBTq8cvM1A+I8mrmdDgCNBSFTTVLW+xzZHVqAbscOVucdwDZ8K5HiYEqUrH3WrEwLLxjyhGw4z
	cD9euudxjiM2XhznmKabBOmHXHLKRq8atjpi7wALYc5iJf7voiJv4NQNqto0db7NIVjX6gS3Zgp
	P+rH27ICeg1Vacgd8dvF9Scv2dLDTmHFOg18l7RdnCrQpQjqSRLcx3au1KGt07zDmcZQKLlzxGE
	VxHS9HI20bzHfDDnksxKX64QQPMJHnsyRl7O3GZyw+41od4u+vcD47xMR9e/0RRJDf5M9RsWL8Z
	UmYDKUhAya2gXZdqaBTK4DAa3/5uH70G/BX9WX2CexFHWXzbiNl5aPa4hmwywG1fwPVl0oAnK/6
	2ScAom4edGinANrNlkjMMSCedYXC4HjTW0g==
X-Received: by 2002:a05:7300:7c0d:b0:389:9f31:5600 with SMTP id 5a478bee46e88-389f640099amr7125374eec.38.1797203126544;
        Sun, 13 Dec 2026 15:05:26 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.25
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:26 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 14/16] lpfc: Increase the max_luns default value to 65535
Date: Sun, 13 Dec 2026 15:30:20 -0800
Message-Id: <20261213233022.89178-15-nkirkland2304@gmail.com>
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

    The lpfc driver has defaulted the max_luns driver parameter to
    255 for many years.  To meet the product asks from other OEM
    solutions, increase the default value to 65535.  Customers
    that need a lower value can still rebuild the initrd and
    force the value lower.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
---
 drivers/scsi/lpfc/lpfc_attr.c | 48 ++++++++++++++++++++---------------
 1 file changed, 27 insertions(+), 21 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_attr.c b/drivers/scsi/lpfc/lpfc_attr.c
index bb5c84f0b787..cf5476188940 100644
--- a/drivers/scsi/lpfc/lpfc_attr.c
+++ b/drivers/scsi/lpfc/lpfc_attr.c
@@ -5430,28 +5430,34 @@ LPFC_VPORT_ATTR(discovery_threads, 32, 1, 64, "Maximum number of ELS commands "
 		 "during discovery");
 
 /*
-# lpfc_max_luns: maximum allowed LUN ID. This is the highest LUN ID that
-#    will be scanned by the SCSI midlayer when sequential scanning is
-#    used; and is also the highest LUN ID allowed when the SCSI midlayer
-#    parses REPORT_LUN responses. The lpfc driver has no LUN count or
-#    LUN ID limit, but the SCSI midlayer requires this field for the uses
-#    above. The lpfc driver limits the default value to 255 for two reasons.
-#    As it bounds the sequential scan loop, scanning for thousands of luns
-#    on a target can take minutes of wall clock time.  Additionally,
-#    there are FC targets, such as JBODs, that only recognize 8-bits of
-#    LUN ID. When they receive a value greater than 8 bits, they chop off
-#    the high order bits. In other words, they see LUN IDs 0, 256, 512,
-#    and so on all as LUN ID 0. This causes the linux kernel, which sees
-#    valid responses at each of the LUN IDs, to believe there are multiple
-#    devices present, when in fact, there is only 1.
-#    A customer that is aware of their target behaviors, and the results as
-#    indicated above, is welcome to increase the lpfc_max_luns value.
-#    As mentioned, this value is not used by the lpfc driver, only the
-#    SCSI midlayer.
-# Value range is [0,65535]. Default value is 255.
-# NOTE: The SCSI layer might probe all allowed LUN on some old targets.
+# lpfc_max_luns: maximum allowed LUN ID. The SCSI midlayer requires the
+#    LLD to set this value in its scsi_host template. This is the highest
+#    LUN ID that the midlayer allows on the LLD's shost when parsing a
+#    REPORT_LUNS response. It is also the highest LUN ID the SCSI midlayer
+#    scans when sequential scanning is used.  In modern linux distributions,
+#    REPORT_LUNS is the default behavior and sequential scan is only used
+#    when the target's REPORT_LUNS response is invalid. This value used to
+#    be 255 for three reasons.
+#    (1) It bounded the sequential scan loop. A higher LUN ID can take
+#        minutes of wall clock time. This was a concern when many targets
+#        did not support SPC-3 so sequential scan was a concern.
+#    (2) There were FC targets, such as JBODs, that only recognized 8-bits of
+#        LUN ID. When they received a value greater than 8 bits, these targets
+#        removed the high order bits and only saw LUN IDs 0, 256, 512,
+#        and so on as LUN ID 0. This caused the linux kernel, which sees
+#        valid responses at each of the LUN IDs, to believe there are multiple
+#        devices present, when in fact, there is only 1.
+#    (3) The work-around for customers that wanted larger LUN_IDs was
+#        to increase the lpfc_max_luns value and rebuild their initrd.
+#    This value now defaults to 65535 as production targets support SPC-3
+#    REPORT_LUNS and competitive FC solutions default to 65535.
+#
+# Value range is [0,65535]. Default value is 65535
+# NOTE: There is a chance the SCSI layer might execute sequential scan for a
+# target that does not support REPORT_LUNS.  For those customers, the work-around
+# is to set this value to 255 and rebuild the initrd.
 */
-LPFC_VPORT_ULL_ATTR_R(max_luns, 255, 0, 65535, "Maximum allowed LUN ID");
+LPFC_VPORT_ULL_ATTR_R(max_luns, 65535, 0, 65535, "Maximum allowed LUN ID");
 
 /*
 # lpfc_poll_tmo: .Milliseconds driver will wait between polling FCP ring.
-- 
2.38.0

