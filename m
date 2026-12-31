Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706507;
	b=Ywh/VhUlTwLY3HLmLsoAiVASl6l97BYJ8hisjYPI79ChMeeE5oJwIYPcM2h4UzGJMbZ3
	 BhMu5dSCZ9MFXgUHqwGIb1YCHoHs7l/FycAJycS14LM5fAl6kj5hLBj/DGIvuoUVlsluh
	 4Km/joTgqae9MZ4HCiSjR/5CDjp8Ay/teHx36xgWB+NckwcOM350VnJ/BlNirPC0QtBff
	 XOVdvLq+YRKLVxzGrwRNFia0YyLQXAwj9hmaH/bxZPfhCKgp400cpHU2CgnLsqnumlfbB
	 5B6twY5YddgGLUbhesA561B6uuCEUcRD7240vTLxppszFQbxZIh7N8NizWJSqmoWeig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dq0TXH6Vtsa8zgNeFrP0VKkDSMDx1GVM5wkNjt3pY+0=;
	b=gG0lsB8Hd79BcC9C/vkZla0z6Vsh6jE6tVCARzp+xL48KFXxb2mrY6TaA7toAqp0JWEz
	 G7BDHjPV8R4HQiXi/9cc9zkYU7ET/y6MXcuTlS/FXY6cTskbjdfxnNIrmtFP+8T1TO0lt
	 mGtyM1XDm89ywLUG2PlWXxvWpt1UmTcFZiqfn2cM1zkbrQfCm1sOt7jRsNPaUTpNuXKTL
	 /YAOSsSQFQUshkxm/uFWSlCASXUyn4x4vPXJJydSej7zp2whrzBiBwRK6mwkN0JYieQ0R
	 5HgZVmfYqvSIwpFA177CZuhBmjwy9gCnjXAESGEb1sWxmOB2WXhg7vjcPSOJ9KJIpqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MgIzn3Pq;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C95606A683
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 08:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C95606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MgIzn3Pq
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38d03109f4cso5131475eec.0
        for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 00:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706506; x=1799311306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dq0TXH6Vtsa8zgNeFrP0VKkDSMDx1GVM5wkNjt3pY+0=;
        b=MgIzn3PqXTI1fQZVy+otRDikc18APt0C2JXkx7r4RuJnowLrxYSlKLg0r2EMwLm1FR
         mbFDZnRr+GeuJjYiY8WJM+A9dNfstVzvizOa3fgDzx0gJbt62u3ELzXFrMpAuHjPAQgk
         obA3M1VR6jGJsvuI3C/WTWoHKKPF7pyRYd6iLAWKggcCPuNWDjX0KLsX8XUDWDQUDV6G
         LmD1CVpA++DoddTUII9u7mXN55/3TVhLJ8RPVUqYEHe4Xw09sQBZKYINQh1UdXEfcykq
         Ctsm0wsltWDm/KZpC9MRriJklRWAq8JwmEzloKPL56kMsF8toYkbiw7nkezkqbSi1AAZ
         npAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706506; x=1799311306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dq0TXH6Vtsa8zgNeFrP0VKkDSMDx1GVM5wkNjt3pY+0=;
        b=WrGrUcuR76BBhFuErebsf80ft0EY4yxDgkfsWCYv5TkhhfDXVW5Qq944iCkor0aGrR
         Uuqxm7zwhlTm9+TBdZibnhwFtHzyUe4KGTnsFFtHfj9cu6Yuy00qsDr0uLlfGhbsnauf
         VK3jgeYANBAfojtOn8K4ov3uqXmyWzTeA1r7MDMlLMM4loWfZK2wXx7iMkc7KxZkX49h
         0ENOAvrgGi7SX8xhlySl6hejvGHQint8gqJi37JBjeL849tWU8snqrS80Y/zUsSR+vEz
         V/j/OPZtCd23J638twGq7JWiefRrlCQX9kFDi2DzI8LYRn1xVGpdoMHVKdWZ5bClxaem
         CnAQ==
X-Gm-Message-State: AB4q+uHPXQa+S4hx1lhK4o5YTyeP77IxibM4NVt8YuLB9uh1eZQYSd3A
	7aeTzy6WVqN5GQJm7urBiQt/5exGmO/p0WnGeYMJCU0SXapDFw5fKX8nzRirHQ==
X-Gm-Gg: AZFdTZeJkdcr6Zp+OyUS0+91t//3ODVkpGf0tTeZ4HWQ/9T6tXkGDKOQe540iZBcaQa
	8M04JruXAC7rA+EbtkGysSmHVeLAVEmk3DMY6Gti1Opus9UnwbY9tuB2KJc4tVRP0HSIJIPuIuq
	6ANFF46/c7kXy55BxEIsIpp0lnFR2BIScAy8sX0xn1rD87floGfETaoQjU0zIRuRogYSeS5f01X
	aV67ptrWN0ybpy2MUWdKkALrUQW/HWR8fWE9POWXQOujjNx3x84LpPTOf6z2CnMEYO+4STorihP
	iUPFrZeDC/mLVMAXXcAHspV+Jzckw7A0R8nzuK/jLILFxoAnQ+gnKXQ/GNIQOHFTDlca9OgtlBZ
	h/Cf3EKoJ/hsp/SzQnqKRUp0zJL4tR8zeNZe9H6a/pYEPDBCqrTU+z9hyfZ8BgfjtNzzuFqO+8i
	alZeErGspqlw17FKNxS2inMDt40FlGWYUVLKmnq8U8WNnLI+h4pNd0bGJCbJE0OlxL4WejCeDh1
	Yydc0ZKfWZXrY7CBcrkJDQx3MC9zqTr8WHYzBUTcuSAvVLld6Ukfmy0ssztvpgK75cS3Rq51YPW
	Dn8w/448IhmQ1hBd4jP4Y2jskg2oU1Z7tZGZbRI2RkR47A==
X-Received: by 2002:a05:7300:6d23:b0:38d:4988:dcc3 with SMTP id 5a478bee46e88-38d4988e50amr19739549eec.18.1798706506347;
        Thu, 31 Dec 2026 00:41:46 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm76270874eec.29.2026.12.31.00.41.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:41:46 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] scsi: mvumi: Clear DRBL_EVENT_NOTIFY before allocation to avoid IRQ loop
Date: Thu, 31 Dec 2026 15:41:37 +0700
Message-Id: <20261231084138.633091-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231084138.633091-1-congnt264@gmail.com>
References: <20261231084138.633091-1-congnt264@gmail.com>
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

In mvumi_launch_events(), the loop condition checks
(isr_status & (DRBL_BUS_CHANGE | DRBL_EVENT_NOTIFY)), but
DRBL_EVENT_NOTIFY is only cleared inside the if (mu_ev) branch. If
kzalloc_obj(*mu_ev, GFP_ATOMIC) returns NULL under memory pressure,
DRBL_EVENT_NOTIFY remains set and the while loop spins indefinitely in
hard-IRQ context.

Clear DRBL_EVENT_NOTIFY unconditionally before allocating mu_ev.

Fixes: f0c568a478f0 ("[SCSI] mvumi: Add Marvell UMI driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/scsi/mvumi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/mvumi.c b/drivers/scsi/mvumi.c
index 91c2db697c69..13edd3dfed32 100644
--- a/drivers/scsi/mvumi.c
+++ b/drivers/scsi/mvumi.c
@@ -1748,12 +1748,12 @@ static void mvumi_launch_events(struct mvumi_hba *mhba, u32 isr_status)
 			continue;
 		}
 
+		isr_status &= ~(DRBL_EVENT_NOTIFY);
 		mu_ev = kzalloc_obj(*mu_ev, GFP_ATOMIC);
 		if (mu_ev) {
 			INIT_WORK(&mu_ev->work_q, mvumi_scan_events);
 			mu_ev->mhba = mhba;
 			mu_ev->event = APICDB1_EVENT_GETEVENT;
-			isr_status &= ~(DRBL_EVENT_NOTIFY);
 			mu_ev->param = NULL;
 			schedule_work(&mu_ev->work_q);
 		}
-- 
2.25.1

