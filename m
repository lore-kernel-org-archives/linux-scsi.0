Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020778;
	b=4rCelg6uyUhUye7+hzwpuUOGOq0xUF2pfsfplLLZaUg+mleW44TdmB08/6ExTsaP0MVd
	 Srl8z6Sha/5hSGtRXLm3hNaTy5HjtprJy30GJg5A4yGbUk5DO01pIelK1o6zCk6/4Zish
	 V87W024bBPOf1w8ct5p7AjkheDsRxYqtpD0JsGefSuJOA9sEzmBEsxABcoL1Gb8pEPJb4
	 fTEiQhDI2WOe7WiwqY/r7bepKlD+SynAsd2Y9ic0zwYbVhHPvgXc/KwuTG+vGK5+06wLn
	 2pqq5M+cKpCREe+Esl4EvKIEutyYzDuqXb7clclx1/bfv/9KHfkpn8o19/nbI4yh8cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020778;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=3BCuNXdXl5uKMkF0ekEqlr0CDowZs3cIQtQ7w6f4Og4=;
	b=Xa2jxyS6PXfks7YUjdMpjLM50JIXJVZkr09BagBP4HC8HmKw+hI0BFRvLzbRrYs6oXDZ
	 oSOoiiFYyUpMus4GPUqLd8oaGv6773Yf3KOPa4DQOOho8mu1xnj1eFKBt6fLmCBtek6m/
	 vSkM2gCrq2+6hnhUecI5IffATad0VJ0gMT0hBbwZso5dn7LSwEQT4CqnIr4lvP3CBmeTK
	 4PFICJ9Ap2/APZ8R/wlfHg3VnsUPYpur3JPXQ2wFRG8wtBBuSx+264AlLcLstJnSJKT1y
	 aFnhIxhyjSEXokSBkQDPqrCJgOBfbNx2W6EbMatSnio5xtUPTazSxpyPN44NGDyCQAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=H03c2uKf;
	arc=none smtp.remote-ip=209.85.128.228
Received: from mail-yw1-f228.google.com (mail-yw1-f228.google.com [209.85.128.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BBE606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78BBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=H03c2uKf
Received: by mail-yw1-f228.google.com with SMTP id 00721157ae682-8b7d25a7276so14637787b3.3
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020777; x=1798625577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3BCuNXdXl5uKMkF0ekEqlr0CDowZs3cIQtQ7w6f4Og4=;
        b=pFBbWsi9pkyaeEpxF0VxxQ2m0+JL8vvbtskuNc31c25f73lg1MkgnZeffluaT2dRRW
         7p2ee2wtBfMXYUCsDwSs7YbRMc+vUwiJt5e17BBv54m5OPkQIdMggGXKj36syaGgxabS
         ZvQufdsAPfzko2PRbdXsdRmBJXLErmEmtXEAAJrUF2OE/O9Sz2Mb2IJEG9c1oDBJwh1V
         FjAjqwTCKKxd7jnFwqN/ncII0R+U9J86X4P8i3rOU88nz7Zc2bkqepv1wR6HspJBhkBB
         xY97g57HfiQ/HPMB8Y8NN8WDXEq0XY1Rpe6awsMJapsPl2mZxBTw8O84S6uIw9g1PPkR
         Guow==
X-Gm-Message-State: AB4q+uHiHuxk4cD8nTcfBakPPV/rw2SFudsiueI1UyjfEBS7NQ+ps3yC
	d69QnSAYyUSfW66Pd+wsQVffAfSvHKt9qNG6hz/N4UrMfugR2edUyA2KUsah8eX+bGuMfAF4D0z
	CWegpmF11Wkc2O1wULfTsrxvLzJK+bQoc7d/3tb4vlpFwNvn2WZE600V8+gfbXODPO5c0+ogJqk
	dWyszc2GsHVkmTFItMn7Ap3mGZVf39LWVNQuDd1atO4xsB/y09SJCdrGQ5m1tBwHr4lA59W5h4e
	fYXLcbtpq1yPUS4Qss=
X-Gm-Gg: AZFdTZeUoZ+yjPop43a3UW+q7PcrEzMa60/mPkwjFUAB5Hwrhus05Q6BoIuNuieTDZ+
	VyVEGMFrLSDGq8FsUBOQvqqcNltxCriqkC/W6aVnY+4ZWqA4XhZ/70qA03y6G0cUMFt4oYo9ZBx
	ieI3n4vMJiEC+kvvonumBYMo5sjI1uYpgv5z4njUiBviuBG4keMf+9py8RLjfD3TkND7jYAu4OC
	mSbmwSjz9KfKlaO+OEPg0FAznB9ksjLXRYK/xgEBd7SyxDE7gfwAohckTpvEHbv1gFuAmPLmxKX
	LbbdkSCLojD6sNjdrh9pRgaWMfHroV/1nkwn2rQ9hZhACX/SmHiNpFquuoa3Y310zqaxiCjqTpW
	s360+4elg1GXHJm3rHSzHIB0Q+kbgsD/kNW0PlTkhj3rXypKRFidgQ/7S+snV0/wbHEovY36Idl
	Tg7HEv3aO/n83KDTcP1/uIJayxoler+mKckdPYeHlsnXeVgj8rDTI=
X-Received: by 2002:a05:690e:1189:b0:682:f7c:ecb7 with SMTP id 956f58d0204a3-6820f7cee75mr1573600d50.7.1798020777413;
        Wed, 23 Dec 2026 02:12:57 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-681d94a5821sm430318d50.12.2026.12.23.02.12.57
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:57 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f716ab12f6so23736255ad.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020776; x=1798625576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3BCuNXdXl5uKMkF0ekEqlr0CDowZs3cIQtQ7w6f4Og4=;
        b=H03c2uKf0VbuxcXmKEQqppkR7HzruDyU3bgvKyCFfnk1hTHfOMNo17Z/c7KOynHtFX
         W2jD6eQ+w6NgaTmQ+NmHKNlieTeIhwcbntna/CIRRBYXPIZnEmHXB7eI4gUwjziaeKhn
         xn7ph7kvPg/2nlzowiMvfHucnI0ONh9lLmbHw=
X-Received: by 2002:a17:903:298f:b0:2f7:66f9:c648 with SMTP id d9443c01a7336-2f772142fd1mr45003295ad.34.1798020776282;
        Wed, 23 Dec 2026 02:12:56 -0800 (PST)
X-Received: by 2002:a17:903:298f:b0:2f7:66f9:c648 with SMTP id d9443c01a7336-2f772142fd1mr45003045ad.34.1798020775746;
        Wed, 23 Dec 2026 02:12:55 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:55 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>
Subject: [PATCH v2 11/12] scsi: megaraid_sas: fix incorrect struct type in megasas_debugfs_release()
Date: Wed, 23 Dec 2026 23:52:15 +0530
Message-ID: <20261223182216.16251-12-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
References: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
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

The debugfs release handler reads back private data using a type that
is never defined anywhere, instead of the type actually used to
allocate it.

Use the correct type.

Fixes: ba53572bf02d ("scsi: megaraid_sas: Export RAID map through debugfs")
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_debugfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_debugfs.c b/drivers/scsi/megaraid/megaraid_sas_debugfs.c
index 81698cd83f5a..80725749b316 100644
--- a/drivers/scsi/megaraid/megaraid_sas_debugfs.c
+++ b/drivers/scsi/megaraid/megaraid_sas_debugfs.c
@@ -79,7 +79,7 @@ megasas_debugfs_raidmap_open(struct inode *inode, struct file *file)
 static int
 megasas_debugfs_release(struct inode *inode, struct file *file)
 {
-	struct megasas_debug_buffer *debug = file->private_data;
+	struct megasas_debugfs_buffer *debug = file->private_data;
 
 	if (!debug)
 		return 0;
-- 
2.52.1

