Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923252;
	b=q+gaijj8E92QRw+wAG7raYa6DG1V986YY/H9xWqlulRI9rUQOIrs1f701DkTMsqUpJtC
	 c7wG1Dpco8lWeSManABTNMd+E+Q1sry+RD0vdtaEGC31rxyQj+eRCK1UQzCuf7GBC8/k1
	 Ge7Aem2+IpryZaDTP7ljNtCJQt3Qann489ibXhcomgq9AOvkXyI7RohpsrkQPerQsPWMu
	 cw5uO5fTRCRysGv/gIjb1LZJkK2IlSJGaeco3P5wJZV9lNfO+WVgiYMHlwzp0F2vM3ORB
	 YMB6M9b16CkUk6zUJ/J1yxFa4YrKH+KuEiL8YEtgtON73bEDqfduEcdLEo8DK26uz1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Z1GJSGpW55n1g57yLq4PbVuSVpcUQFrq/kM5lqemjBo=;
	b=cRPapYb7Vf7eKUQVg3dKhe/XIlsZSBAHfT07EsL0wOjmrxyjRlahC1B9DC5vW8b1IRIG
	 ZCfqL9WcZ8sRYq3L4UT2kF2xb+A66VganR4Y5NSXTZIS+iHMTn/NQtgQ9tE8t2cJZ2LgD
	 xwQZMAY8R8SHy333vdYCPsThJi54n8LCPy22EwT/Et5yzP8ET4dgAEUKg8IoZhjWqQjxS
	 c6WMFWmDIP2X7sQfLMxbrjARRkEf68g9mtZTSUchGWeVM6jgX4jBRjXgIULVdFapH6kKq
	 3pM+b5Im3HYopzl9Xyj6PuEpwPSfLL6tmtHXga44xqOQ8xte2skn213Vgc/2gBEg7Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYDn0qDA;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF36606A334
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 07:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF36606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYDn0qDA
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f71bcc2762so3102465ad.3
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 23:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923252; x=1798528052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z1GJSGpW55n1g57yLq4PbVuSVpcUQFrq/kM5lqemjBo=;
        b=HYDn0qDAJ2P6ClxTZ/P3EA4RQklCZP+1Sh3yza7/wlqr98mS/4FxXAjUyc4EsDrSfg
         6O9sY7epyYXyMKc3T3hgoJnisC1uLXFcYFMxtieyD5QPcLwuNVS+kaZA+Qj9TfA0ieZu
         /MnhNQBlLv77FlGsVk1L9GYQERI8fohD4/bsrJiwVpLeUonqZxhI+xxv17EEB4uNhrT/
         Ca6PzSsEXM2xrdeZTsVlJua8LbgY8eZtpnRXXp3MaSCqPrlkluq8BR7g9t8XhqyMUVuv
         aVMkdaAot7+haHjzEPaZWkRbAoZAmDkJC8K4sJfEerPCWBjpBEikU9dbbtyU8FhumAJw
         vmqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923252; x=1798528052;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1GJSGpW55n1g57yLq4PbVuSVpcUQFrq/kM5lqemjBo=;
        b=Ich/7Gx+VQbpTpsNi36Oc+ciWkTMmjX79HREpxGxh/WqJ83gtL4OzqQptMuRZ6wyjf
         J3T30B6SJwqciuRUstHCae+tkMCqBG/Oy7dyusCYQY8FAzrDjXncZNu0FRCQUS+tROQ7
         eXobQ0SUiIWNEsbxYq1yIM6engafAGav/cRWLB+bjHrMhWXTh2I/3MMXhv75XtcIjkEK
         eKJb/rBxuDGmzsXvSDPKKqOEpcFcT3VFXI4BDZGi0uAiykrHsaznFLUBY+Q+a3hrH94K
         6CbOqqZbASoZtRAs07/UnSuPp3/oSauD1ZccD5K9TJAaCut4I9Z3i7C6Ip4rB0YuIsiP
         aTkA==
X-Forwarded-Encrypted: i=1; AL+hErFCpEMiv4ed3NXerx8YncSN9ggvC+DXClwgE281HL4Wa+cFAbPHuM0QsUBHnZZ/f8d5dv3YYMHcpW0v@vger.kernel.org
X-Gm-Message-State: AB4q+uGWy7M0THcMJ60ocMFGrasYGfTA5GxfzqfjXsqJbvdMtPSPTSyZ
	/moEiJRVMPNzJco3kgcQGkLKTT5re9spDskMJv6b/6BUW8g2s7JGDpxV
X-Gm-Gg: AZFdTZfQ+kdb5Xbvvz/EecWSNGHrziTPJLopSD0A/6jXvfguaJc6CYgi3HvN2WXRpQM
	qU8OR7TodTOqTQsKCAssRWq1DiHch68YJhqRqgAnwgob3RBO823w2Uxu/qPG+/MZX2RzDDgafUT
	wu+OzNrLvFe27qIE0ouTHjZVejnVWuzozDGrtQo9sm5kd0Fg1aNxt2WsunNcK87e7J0geoQBVjZ
	IgNi3e0+Q26PYrA3pzjIb1WwzxGvO5KQliyQl6i9J6oSa+J0hqWZVeYVa3/CHWB4OFF00PSKH7x
	iDDIM5B+ONHvB67d2PJT2Ocu8zT81d28FVpmpm9VfCejM2TFj5pNSRU6XKJYQnbcm9blgiQA6L9
	92on4K3sAHoAH7ngptbZxh5S/M/E/GUIueRKLgsikdy46bM8Jwu1sQcdS/lZrYvoN7fmsqYV2Dr
	W7ZBlcqKP/1AoDqt8IJZqkcqm3OITIN70KjL32rda9XpiRkYtUS8raUXrpnXMgMWp6uR6WKLb2u
	vLq4JQVCXPd8faA5jPH/6JVzzdKQjn1lmlpdH+tkml5VzmDNgsSpkTd/xwYBZumNEXHTmdzyGCH
	kbS2Ogdp70dlWEYKGPVP8j9+bJH/BnJjsaum14ztHbPt/RxQmd5q2DkcjayxGhJ997ZqWxsfgIv
	X0l/ZdNiMGwSXY54Jpg==
X-Received: by 2002:a17:902:e5c3:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f7722f96ecmr9362505ad.20.1797923251640;
        Mon, 21 Dec 2026 23:07:31 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f715e8eae9sm47747245ad.58.2026.12.21.23.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:07:31 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 1/2] scsi: target: core: Fix no-data commands from Write Exclusive registrants
Date: Tue, 22 Dec 2026 04:06:41 -0300
Message-ID: <7f0c044e-0b69-46c6-ba39-a5b325a80806@gmail.com>
In-Reply-To: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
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

core_scsi3_pr_seq_non_holder() decides commands that are not listed in
its switch by data direction. Under a Write Exclusive reservation, a
non-holder I_T nexus that is not registered gets every such command
except DMA_TO_DEVICE ones, but a registered non-holder only gets the
DMA_FROM_DEVICE ones. A no-data command such as VERIFY with BYTCHK=0 or
START STOP UNIT with START=1 therefore completes with GOOD from an
unregistered nexus and with RESERVATION CONFLICT once that nexus
registers.

For the ordinary commands decided by this direction-based fallback,
Write Exclusive (type 1h) gives registrants no access that other
non-holders lack; there, registration only matters for the Registrants
Only and All Registrants types. Commit 1ecc75869226 ("target: Allow Write
Exclusive non-reservation holders to READ") added the registered case
for reads only. Refuse only DMA_TO_DEVICE commands from a registered
non-holder, as is already done for an unregistered one.

This also lets registrants issue SYNCHRONIZE CACHE and SEEK under Write
Exclusive, which unregistered non-holders can already do. Whether those
commands should pass a Write Exclusive reservation at all is a separate
question that applies to both.

Reproduced on an iSCSI ramdisk LUN, initiator A holding a Write
Exclusive reservation and initiator B issuing commands. VERIFY(10),
START STOP UNIT (START=1, IMMED=1), SYNCHRONIZE CACHE(10) and SEEK(10)
from B return RESERVATION CONFLICT once B is registered and GOOD while
it is not. With this patch they return GOOD in both cases. READ(10) is
allowed and WRITE(10) conflicts in both cases, before and after, and
the results for the other reservation types do not change.

Fixes: 1ecc75869226 ("target: Allow Write Exclusive non-reservation holders to READ")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..37562b903e 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -578,18 +578,18 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
 			return 0;
 		}
-       } else if (we && registered_nexus) {
-               /*
-                * Reads are allowed for Write Exclusive locks
-                * from all registrants.
-                */
-               if (cmd->data_direction == DMA_FROM_DEVICE) {
-                       pr_debug("Allowing READ CDB: 0x%02x for %s"
-                               " reservation\n", cdb[0],
-                               core_scsi3_pr_dump_type(pr_reg_type));
-
-                       return 0;
-               }
+	} else if (we && registered_nexus) {
+		/*
+		 * Write Exclusive does not distinguish registered from
+		 * unregistered I_T nexuses: refuse only commands that
+		 * transfer data to the device, as for an unregistered one.
+		 */
+		if (cmd->data_direction != DMA_TO_DEVICE) {
+			pr_debug("Allowing implicit CDB: 0x%02x for %s reservation\n",
+				 cdb[0], core_scsi3_pr_dump_type(pr_reg_type));
+
+			return 0;
+		}
 	}
 	pr_debug("%s Conflict for %sregistered nexus %s CDB: 0x%2x"
 		" for %s reservation\n", transport_dump_cmd_direction(cmd),
-- 
2.55.0

