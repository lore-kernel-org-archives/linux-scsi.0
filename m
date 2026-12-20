Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769258;
	b=FEwSAmVH4qOlFnrSX9XLW5NXMHiP6O1qVZ4d4ftUCdRqBHeoew0CWFIMxmiBEWcXZ5rL
	 CEUQ1+xuoXKBFTk9iCBHN+uRFjBPa66ApjLGsq4yGriZmmnFPxwGZGlYkfg6ftImjpgV7
	 y//6gVtQRVzANBcb/YJoccz7h09IiEXLI920eMYF7AUgsiPLp1E+W9fmNmD6l6nP1+DJq
	 G6lgVxPRR25MoQHabfYBmeI5jZiC+y1SK3MBlJPndUppWUIMGDCdyp85r5KB2/epglmc2
	 tn3cqKGI1kq1OOWn0Zh5BrumViKE6IDM6n3YNMmRwLLEL5B29synjxmR9GEGwKXTwog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lIngZjz5TgfuzuwincJLYU36qxAR5jOq4NfVMyPgUX8=;
	b=D2mPYjgnGIvIgfFkf6P49i8N5oPzlQZ/twVkHB2LlmIcm1wPHtfnYswzlgHdsdeuSuYN
	 ilHSy/PWKqIUWB7Y3fX7JNsaXh22ICLU2M1+PS7rL8Erfb5LazNdAAdrjCBHLCv4rO2WB
	 exYJA6I7IxMX/O0fcu0KCgWk0LKFMfNIWVyRt1oq0UMMIwVCyYHWtaJmxPrE3MDMHDQcB
	 ZUsBNC2x2nveAya5qsu43nLlDxa3+gjAkilnCxUVfEQYFCeBkIjWHUvAVGwzZ3iDoRsP1
	 +cBUJMzHelhTdftYzhwYgzYFcQZDWDmMlonriae2+cEn8D2xkRB46AANJgk12lYweXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnUOeMfR;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A53A606A31A
	for <linux-scsi@vger.kernel.org>; Sun, 20 Dec 2026 12:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A53A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnUOeMfR
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f1cc963ce0so749426e0c.2
        for <linux-scsi@vger.kernel.org>; Sun, 20 Dec 2026 04:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769257; x=1798374057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lIngZjz5TgfuzuwincJLYU36qxAR5jOq4NfVMyPgUX8=;
        b=SnUOeMfRK48qaITMqtJHacQuSdBk1LYBl80C4oltl2oV1KD3qleym4QFwU91W0Ry5m
         aPkc2Xo9Rp6LxkRv3sE8hkdPclSluU1Q6x8HlV7nUhN+V+atnlI/9s3w2gQnR5Ep9x00
         ntZkwjMdRT04HwYU0WJXdfSshGrhg5FdmJZHOcn6nz0bhrpUl/KjefhOU/uNBkRCAqYh
         uSeKHh5NPLXQ3Ax/jqx5NnB253Rxu3TJK4yvmoUnowhfF0mzgoLdKZ2eI+9lCpZlV8UX
         sHXOFUGyiBeS1SNZDLgpWfa150JpmhbBb5lW94OINdE5dL7WV7w+ZrgZ8JhLK8SxWsji
         P3HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769257; x=1798374057;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lIngZjz5TgfuzuwincJLYU36qxAR5jOq4NfVMyPgUX8=;
        b=G+VgyuEcnWoVomAm15oURtjKlwp7EsK8Cw05Sqg0gz8vJd1gjZjIvuyPE5L19tSUtV
         dBT4GK5Vs4t79GxVrNSUvepqoesG9fpB9x4jP0ScnDb35P8unIky//mMGbY43AbwFnsX
         efkaZsEg4VCqJavkDcuuaGNKpoygYtl6qFxOYfdOMqWXrOUkiwSSqxnNhhHsD/M0UcSm
         /uia34uhIAGnyhVhFs0sYnKpZbDGNTB+PtN0hBFKnayu0BHccdYzC89zXjhtbInppS9t
         ZI2UtiUykLAbBv6c0A1p8u3DE2pMyHLhgaaGz4EJtrVMqxT1LNSuGLPsJwj9NR1ZOpdo
         eL7A==
X-Forwarded-Encrypted: i=1; AL+hErHZIMPgTbJNaI+VC0waP6fs6aul6gisF1oeUFXSVee2i32FKFDrnA+3+lcGV2GM/WFzd57I/fWp7x5R@vger.kernel.org
X-Gm-Message-State: AB4q+uFpDdo/N/VITqYcvDTI0LodxInSrz0hclNRI9eMI/JIyQV9AM9F
	aAJkxPdeuqd5L+ciwJJ9PTML/SkGsxblzVNtKoTsmuiPANrzFuDsM7TZ
X-Gm-Gg: AZFdTZeL3VX7Yzv9I72jdu5HLQUNW5MHz2o+7FcWKwvyss1jA/2/cVv3yfIo29Ya3VA
	IIMBKzP/VNh4ar1TD5HMv/zplGWNQ1tdq2oWu73+bhDZdH0asLeyuA3ARAiZAA0OHfHt0tjpCTu
	2PeozA+cp4ALbkF6080Q52C8pJiEjwpi0c7H8bWbYFmcOvloEhh8YcaARZyov2ZJfIQ0xq6Vy7b
	1FaR2FSbG9PIFnWM/H1W1+L33pr2//vnf3tDyVlXvooN7J10paIlWw4kGl+eYI68Y+furySjWv0
	jAeidZKsEFmEidaHpSgeF+rJ5n0HzGFnwH4psItrzu1WGTxy0q92b2IgXDuawfjOC06V2JD3TTU
	pfjcvBs6MTIQj3SmQsVGcxl0KQbzXPYayXe/ZeXIOFrbay1XDOQ+ovcAgDKKzagg2SrSkNvgyY9
	lzcOKJa8nvv03bWA1TRTK3K0H3mnD4k09mVjpglkdXu0rqhjmcLlTq+I7uyhGHJA6nYfbxqe6y1
	lubffIG23DEWZl6KAfknkk+jGB8b1ImbnDBKwy4KEjn1xrgBZWPaabugJ349r7BfuQPJiBIvQgS
	xR4NSOxB0ho63rPsiR/n2o2ph+/GdvpiGV9MAjNXXJW73KmECiqqawrrwR8y8jZwwL1cRm/Fb8s
	qRH9TZIqUAENKWsT4OND7GNKrwSFyeR6o/dNNGYxFYom2dEcOjnuNcxijeYYAInG3ogv6t6XwdT
	ER9LWXP377FEWmys4Hw0i6Tg==
X-Received: by 2002:a05:6122:4013:b0:5f0:4690:dcd7 with SMTP id 71dfb90a1353d-5f1d9b1663cmr920159e0c.3.1797769255959;
        Sun, 20 Dec 2026 04:20:55 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9052a10sm1038840e0c.16.2026.12.20.04.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:20:55 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: sathya.prakash@broadcom.com,
	sreekanth.reddy@broadcom.com,
	suganath-prabu.subramani@broadcom.com,
	ranjan.kumar@broadcom.com,
	James.Bottomley@hansenpartnership.com,
	mkp@kernel.org
Cc: MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] scsi: mpt3sas: handle non-EAGAIN errors in mpt3sas_base_attach()
Date: Sun, 20 Dec 2026 12:20:40 +0000
Message-ID: <20261220122040.3989-1-davemadmaxxx@gmail.com>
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

Fixes: 19a622c39a9d ("scsi: mpt3sas: Handle firmware faults during first half of IOC init")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Add Fixes tag (suggested by Sashiko AI review).

Found by static analysis; compile-tested only.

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
