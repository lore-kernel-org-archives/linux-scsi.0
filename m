Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721038;
	b=kCfzcp2il3pk3ZPCHL829RBIi0Egq9Aqao8qtyKSNgnDodpyp9S0LCVFye8crx9I8HiL
	 443EUa8MBZjFapftXWlxZkExrikQtffeIIjcWSNdIGvCaSEBLVHS8smk7Gtv7YFX9Ujuj
	 Nr/MNzoKg2NhhTfpGMEF34C+3ubfvrbTKdTsrGshheO7GHGNJm47VuT/WHz0R1EWkWiEO
	 3t+nRMbaNKBZ8AnHOtREbJNNhmNX3qSK/byHgBO4H4TWLmxHo4YrglAomINijE1tBdaIZ
	 TpnEsHkAIpOa0Hr+y4tIOtvxoHB12Hp8zT7nZk1UlXNIbUhrOymDELdz4ITuwpvUWkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6ngdhCguWbPhJPyafUXGg0zl1sJwGYf2FKpOoEM2rX8=;
	b=gonxOc1D8TbL4Sev/LlchcTd8gxiiK8QMaMeQ473DGRNuQmwoAy6aMvJs59PwfJJzSwY
	 aj6fwVsubPPe02lhTrWmnO0z+K4jfPCCT5JtwZTYfY+wih7XWytuskxPHncpMQLGtEZe8
	 NAzfQbY69tHnTTD7sSc2eK4vxqVAlgNLBdgwLrrpWCnI6zJ6ZU0egJehj01r6YqLarn0E
	 u+Bt1/MGQKLNJDfedaqJqx2AkZxp36aoyRy5KJSd+Dbb68H4A8sWzmJdyB4Npf1hWeLbk
	 f2oVD1G0vzac+YabY/RCjw0pgWmtAke3tESwyi3YW5UVG8CVQ9rdNkLa4Kg4bbKiCXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WU9i6VjT;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8B8606A332
	for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 22:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8B8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WU9i6VjT
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so1681388241.2
        for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 14:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721037; x=1798325837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ngdhCguWbPhJPyafUXGg0zl1sJwGYf2FKpOoEM2rX8=;
        b=WU9i6VjTAYKq8vMpO6jBj8CHFB5dW+mVsYuzDFnrR1NNflnXv8h4IiiiK5tiKne/qe
         AHNd7bMSVccOpUj5rzzq4E3kqFdgiQkFsofqm8nwOgeI8+Gh2PPNWf/swrwhzoddKuNp
         Op81xvgU1L2gm7hLTQQubzJ1eu/mrzt8hIbsi253YiWADLEROl4zitEsnunWvZm78lqP
         lzOgUO7sJBOVdbtwAIFGQ0AjPWXT0n6FGHGb6DD8YZTIXwd6xMGdqQbJvgjl08HJ7gZS
         GAqw1EQC0BKdIBmlk5jJd06QYkp83cUAvib+79itZCZzsCm3hEkLVpt4Anl4cZ+Qw8xj
         jXWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721037; x=1798325837;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ngdhCguWbPhJPyafUXGg0zl1sJwGYf2FKpOoEM2rX8=;
        b=IBDb+0/2OFmaY1oE+pVU3/kkIIXDB23PxZy6ECOG8gcKRpngcjuP6JWocxscWy1cFy
         dop9cnRp8yhwVS6HILWLa/HTWyeXSz72T6rUzoouoGHoi5Np8YIk1OgcJaKYJryggalw
         j/1W+99bwZOLMihCs3AwWq0o4/z7AIi+KktFHTXWcbWJWRCwR+AYqFVqx2KX8nFACJyL
         zNFGk+ZNIuvekD7dNK9VGs6AsZrrFT0bUAseUiPbhjQd97h3HUMzMPUQ9qFM2gbSxjhB
         iNA+5et7pzBUo4bhPQW5/qYL7HOeZAJNvAPrk9ijPM2oQKg425bNbEbxBEGM9NyW/7Ez
         vHeg==
X-Forwarded-Encrypted: i=1; AL+hErEJu/gVpOESr6AEXh7a0w2cM7QyFwQK27ySvZATHnXw3tmXTrOwznQxvurCVRpIjdq9qMoeobhJw2C/@vger.kernel.org
X-Gm-Message-State: AB4q+uEqNmdw9nF16igBV9X3+J6Dgj4HTwHgBXls00ARJVHMZ/41h/sb
	aJMs+X7KHGv5pTLsOqRHs4TKGTl6aB/BLF8DGBh/9mbgW0oA4g68hcjQ
X-Gm-Gg: AZFdTZeOtk9Wy697KrnKFbDB1F+u2qjCl4NUoAvxEGBeINkjMRiMo9tLqLemcLFll5g
	gC5BXmsKysCGofyTpJXeLPmQBKAtKP4z4NMTC6xFAfnEXfknCpIWzKR2F/8YGKj+F5IePHWJAmR
	5lMn9jXeevR6u2g27JMgnF8u0o3TGEZwBodSo85F5w0XPmQhDBJJeLgw/6tJeVov1SLgYEXJqMj
	fxwph0Ww0MEGs7SB3NdVgpZRrDqczQ+C4JNtFUQ9L94mBilYa6+TFhctK5ekNraanC6od9sgw9w
	I/2cwRMBNxXPv8gr6pvjwk3nCdaWR8XxqenrZRtGmSZEXv3zSUjs8QH5pvRe9Hxf40DqupfWv09
	HylCD1VKLTt4d5Q5Drkl5VMR8gX/hZj6FQGiBZPcJMC+kWAv3nxs9MSnCtKueQ7MC1D6AinXoTV
	6vLi9sMDaLnUUER5sNrWarHKALHgtYzH5P0KWiTa01xtUjK/c4ys6yvrB8scOUIqnnc9waJEuVh
	bCziphWTwzalj05XUgq76ftsLKQB9pUDqvdfZX13eJnRzQd31OAaNrOuWd0xBaE/CcsKh39tSqV
	VEniv8gwPF03iEaiz8Z3g8nlzwrOE+w1i0rdSNqBGAgizARCGtqdvbT1D2fDQlRVEpqzbt7WomP
	exx4wtKjJ5QJLvsXvvszyiFhgTmglcrLSfGDMnH4Q0nGZu6mbJ/jxWDmM4zFOMyB4nbX+87qsmh
	FF1w==
X-Received: by 2002:a05:6102:580d:b0:7db:56a:eb07 with SMTP id ada2fe7eead31-7dd9094e56fmr843866137.36.1797721036719;
        Sat, 19 Dec 2026 14:57:16 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm844578137.9.2026.12.19.14.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:57:16 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] scsi: mpt3sas: handle non-EAGAIN errors in mpt3sas_base_attach()
Date: Sat, 19 Dec 2026 22:57:11 +0000
Message-ID: <20261219225711.31509-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In mpt3sas_base_attach(), the error check 'if (r) goto out_free_resources;'
is nested inside 'if (r == -EAGAIN)'. If the first call to
_base_make_ioc_operational() fails with any error other than -EAGAIN
(such as -EIO from _base_send_ioc_init() or -EFAULT from
_base_event_notification()), the error is silently ignored and
mpt3sas_base_attach() returns 0 with a non-operational controller.

Move 'if (r) goto out_free_resources;' outside the -EAGAIN retry block so
all failure return codes from _base_make_ioc_operational() are handled.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/scsi/mpt3sas/mpt3sas_base.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt3sas_base.c
--- a/drivers/scsi/mpt3sas/mpt3sas_base.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
@@ -8666,11 +8666,10 @@
 		}
 	}
 	r = _base_make_ioc_operational(ioc);
-	if (r == -EAGAIN) {
+	if (r == -EAGAIN)
 		r = _base_make_ioc_operational(ioc);
-		if (r)
-			goto out_free_resources;
-	}
+	if (r)
+		goto out_free_resources;
 
 	/*
 	 * Copy current copy of IOCFacts in prev_fw_facts
-- 
2.43.0
