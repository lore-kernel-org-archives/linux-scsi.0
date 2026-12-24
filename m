Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139435;
	b=WX5AX398o9vcM8BIlEYEdd0k+2bRwCdDgGcMtA+FAEXaU8onRDeSo26k4MaK9lfrkk3X
	 d9GLNjtZ/F4mkSByHMZXxvBz7ZKRoJmoxl8U60fJLysSMpiWDrpMv7dlJ/MbcdubGyKG9
	 SIwLB22oJ3FGZFmvLKD2YFGmR1Bgunv9ehB1iTtTRvIcYIvNEqAd+fArLPtLsstV7how2
	 gbxLab7MJBi44qIjMYE7DFh4Fv3H9ZpCx/MNOgi3t8ai9Ek2KYWNUBzElzNxLYMleCDWj
	 MgZRg/U29yItMGUcugUmtR447TjB9W543NhhTfNeLtNt7gkAEVv+0LUcshOTIqtE86g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KjjM1l3QjJE8WFZ//Hi11TWCGA+kn3BVZhm9IRJAmkU=;
	b=uIVVd1VZS+pKX6OwasHuHGlrAtp7NSfvNfxGyC5o+oY/9bZ7m80qz6Fxm0oDh7emhi3V
	 4PtVT2RZNc8eP9d1ep1RI8ejZM+EyPOxOpIXGoLWZ+ez6YSlbPT42NE/rniOk+MzIcyJF
	 PtzlAVF2Nz/QDJV2ZcfC+gu7lQxcW+eBD79Kkf3ZmwSXA22QMBhCeS2RrP6S5Gld0rQmV
	 khVqLSSECv1wVUCOCnDJG7lp7pU/iCLq952olDMoU6wRQAASqjwdZYGsal3lFOJ9ENMNC
	 2/1gl4HyOWYhPNTDMewM336u61ozn9+/BrI3KnEdBAo9LMupb7fkvwZx42QvGXJouVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ui/bQJrb";
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E98B606A31F
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 19:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E98B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ui/bQJrb
Received: by mail-oo2-f10.google.com with SMTP id 006d021491bc7-716d85c01f6so812742eaf.0
        for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 11:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139433; x=1798744233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjjM1l3QjJE8WFZ//Hi11TWCGA+kn3BVZhm9IRJAmkU=;
        b=Ui/bQJrbf6qeguqVB+gyZrewkSSbLzLygvAmd97Vf9WKlEkzcEqe2dMbZHfoLabnK/
         XGCcoRXRN29X5maLzYPkQr9eI0NzpqdRHZqClW9qOu1PaZtYgk8kQorgrSAl0PLu5KU9
         g5OrUycsfwYQlqshPIeFcXvqZN6oK62qEZuyU7Pk1c6bSgmIf7fq+2EBugCfTTyk4COq
         4JQEihwEQwq6csRg1h8xw7StKT0SrKtFrstAHOoWa0NqQYaD4yLA7c70YZwVjJ4dXG1X
         udOgMX6M/EXBcyUq6JQGzAA1RW7vFbytiQ9dsiXW7Wzf+SFpQ4rNIZLVhkoBjbfiO1ZJ
         0iIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139433; x=1798744233;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjjM1l3QjJE8WFZ//Hi11TWCGA+kn3BVZhm9IRJAmkU=;
        b=CYvToSb9xg/EzQIQACJL2yJUMSl0L7eu3bgyjtDlEVvWhwpKime+0hoZpk3LoY23kt
         pZ5OchUUAPlrYYoOHGt59qZXfBCDUfTwI0DJO50TbTodrrH/ydoTuE1L01Rq8gktD/lZ
         RSBHEuSXJSCEEWr5DYU3oGZLayFtkCcqsz+Mjs9rBr4E8ND+STeTLEdh0X0NN7EhQgdn
         e8TJSRmfRRHnI1JZfIoodzq5w1ME7XxZ9W4xdw6muleBzMWxqEnU6GO4xMhX8wfLmFWR
         2vNLUWtzVy3gpIILX755T+mZCSpLmdlQvLwoOP6LHoC7j0mB/8NdldQwkw6h09L1dmnF
         aQhQ==
X-Forwarded-Encrypted: i=1; AL+hErGCHxX9JF2Be0xODSqO1FvPohM+I7esqTZxBATr8MfGLlfJ3ehxIacVNj5M2D2PMUJhOJG7THn3Q/Uz@vger.kernel.org
X-Gm-Message-State: AB4q+uHBhdu8TR+9X/SLjwlpRZuVHdsY7+cFgqFyPhf/Uqwmwb7HQZEa
	H7ZIjBWwrFHxDtbwJQLree6UGSXK29wdC/JOK3V4P8l4Z2NdG4or3wkSdbo4NYkPM4BDcw==
X-Gm-Gg: AZFdTZeMNYdeTvBMve4qOB6vioov9jrQyzpH/7JxcXy4zy5gFyusj7jA6PUAqUoeP+3
	wF9D3EXhpqyO1bomOCTVpbsxq104S77iv2QW5kkfjjYuMsIhgSmpinZOd/ZKB27Xy2ICEJaA1AE
	eLRvwU9gosBD13slZY59qDolzUCGQwIuUhGU7yT93yHP5NNlYcHBIw0dlj/+j+xKu0kZZS5PdJv
	kqpdeuUA75k+R0DibsD7u59ZF4br8zHuySlddH27cmn9ODl8SqvuWeJR6XA5WiFm3xTKs2pub3h
	YCanpj7AY+jnFebEpN9DpK5M35z0VYlNUHxGgnC4IB5NIRXSQl4iGHsfu8BUlAIq1wExevwVYaF
	icuDlYAaWMoDxCN44CQt+Kraic9eJltY17t9O7UTBATT7rFOZsyNHwEcahhEuNhgd7FgDnDiCeY
	wf66MHf8Jvxr+w9TxdEZQaKpg0kw/RSTTBIDx9cl1tkPCG1q7pyZ1rVWQPipwtDJHBEiOvynObD
	68DUt1W7CJG2rPWfXoiMKWRxIddpS/ec5FOHuupaedR9V1QFpTJjki8loFYHaskMSpLdA420PyM
	Vb1m42xxb2HRCe6l/Hj1v4dT/3en6ZfMcacIxctgGx5EG//WYfj10kGfeVnTU75psXZ8asnwH8D
	7lpk03Spk/ejUzF/PnA2KzLyTi3M=
X-Received: by 2002:a05:6820:c85:b0:737:9be3:ddc8 with SMTP id 006d021491bc7-73ac4002d18mr7574103eaf.24.1798139433271;
        Thu, 24 Dec 2026 11:10:33 -0800 (PST)
Received: from fedora (c-76-142-242-58.hsd1.tx.comcast.net. [76.142.242.58])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73788b39dd2sm9362447eaf.11.2026.12.24.11.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:10:32 -0800 (PST)
From: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
To: Dongdong Hao <doubled@leap-io-kernel.com>
Cc: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
Subject: [PATCH] scsi: leapraid: return -ENOMEM when the PHY array allocation fails
Date: Thu, 24 Dec 2026 13:09:11 -0600
Message-ID: <20261224190911.678592-1-hmjm081106@gmail.com>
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

leapraid_internal_exp_add() returns -EPERM when allocating the
expander PHY array fails. Return -ENOMEM instead, which is the error
for a failed allocation.

Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
---
 drivers/scsi/leapraid/leapraid_func.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leapraid/leapraid_func.c
index 573bccf1a4ce..fa82320b2fed 100644
--- a/drivers/scsi/leapraid/leapraid_func.c
+++ b/drivers/scsi/leapraid/leapraid_func.c
@@ -3766,7 +3766,7 @@ static int leapraid_internal_exp_add(struct leapraid_adapter *adapter,
 		dev_err(&adapter->pdev->dev,
 			"%s: Failed to alloc expander phy array, count=%u\n",
 			__func__, topo_node_exp->phys_num);
-		rc = -EPERM;
+		rc = -ENOMEM;
 		goto out_fail;
 	}
 
-- 
2.56.1

