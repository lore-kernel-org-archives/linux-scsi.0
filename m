Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184791;
	b=XMtBIIOgcAQG8GraWm6hilUEslbU/8gagHFSEcvnqiPebtb/ygOPsjZX/NyZDUFWS3/t
	 nghI0mXBlTzLcRyFBhYDSq68o/lgMaj5Qhic/zGVHLm+OBUmkFrEPlGpJNtVojuZk4L6D
	 0+myB9qyJM0rJMP3bZ4Ne6Tr463O8qHhKmx78RK2KtX8HVZ33xp2NKqMU/oGhKd4W4Rj+
	 75ISRjdHkMJOCPnESoNWmnPcK7MdZeDn67WeHFJ5OEUruT3GFwX5WXFEzbTUKa45zDUBo
	 eYCw0T2OZ+eH4Hojw+U5ZhjwNGlm2cfuWxWCxMhmAFVPwnMLmKBBXwurujz+2syKqRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Lut0mhyS+z4ruakWdquu4IQyGkV4s984cOmOkTK+vpg=;
	b=OExKp0b7kflLcph2LWMHUjDZVvAhNrMoIzZ39U9rMGYKjTFR7J7asSMbN7XRNWcZSj/G
	 X4DF7D4mmZwWRdRkVAWSgP3VDbA2CsFjeIDYfwUEAptY8fAhoMcYgXr4uK4E2ueZEYkL7
	 GkDFCy1+yGTcTnYn0OkazH4HdA7xaSFaIo7DKy13dqmCFXrUlKgbhSpzZZBmrBA22KDBy
	 b3+qiEQKnv97L+gXar7MPdlgq8F4TaDo72+1zYrM8fWDGw2R3g8Oa/jbLTW7/5r+ZIOQv
	 ywvTBYswRRQ6pjx2yg+aMRc7sYTx9lgMnedIpYFPENNf/CsMVi51g0RspHoCVfKii2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YP/bDSIj";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9291606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 07:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9291606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YP/bDSIj
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f717c964faso29278135ad.2
        for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 23:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184790; x=1798789590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lut0mhyS+z4ruakWdquu4IQyGkV4s984cOmOkTK+vpg=;
        b=YP/bDSIj8u+r1Oeu2xDIPibu8SekOgC3u3mszc9AsZEc5ou0jWzQWoGVSPS+oNF5Vk
         xdNeKOTjrjU3ET02Ih2Hn/QOipbNXDtT6VkRqFe4NQJ6cRjpheZKxd+tebTISCbGgUJO
         kLC19WMNoRW2p+6zY1xLwO1WTiRjmkZVGbJ6Cx7brKvuiCMLRRAmT2QJn3KOFnQhUb2D
         394pBjM5W6ntqly1IFO1YkLHpyMR9tLKubmXF5KuV3FKtfmJRBgO5BlDwEf9EFS3CieX
         51ka2aLQGpr/r/VRXEvtncoBb23B9Kr6aerP0WNagewbgrrHwa2xBDW0/YhE6g47eLwv
         xHDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184790; x=1798789590;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lut0mhyS+z4ruakWdquu4IQyGkV4s984cOmOkTK+vpg=;
        b=TcRhBxDRdBN20VDSDVImNLWJevj72KP8E1JpjxrKVEV3RbtuBEWTRsY+mbInO/QpHO
         OmD2Jwtkl4RfB+k7b8vQ/oN33isFDCtNNhEbR7KnpCM7ks1VggIoVBSKZ84dLkR4kbzB
         9NUEb30qOzO7x8OkYPuGtW3lGkNE0RarB3n+cjoUx+kAEwV4ri13uZ6o3N44Uexq8e4K
         FQmf+00u4KDn2oFUr1QT3EHdL6NM3ENhh6LiFkB/4kCFdI7LWiDPejHw1vmn+lJvBDfA
         1I/oqJBkuChSpkzxvD9io+zgFjWZ628/FXSjOk4MFTV+Ysn9qAq0VmWGQc2BiBYkCfWZ
         dmkw==
X-Gm-Message-State: AB4q+uHaWA/wzvTQ+4DXSVxvFgg87xZBRKRcwvl6zIi98QHuUH+w+0ye
	niUmtO6n+EXjEg8DttqavNI5kHpVM6IIcKmUDSrlE06bFVZSMiQySIdR
X-Gm-Gg: AZFdTZcH+SseGT0eiJ398kHfVQp5dxHuVWmq2ceujPuRnKXjh8e/pdvgB8zsVLU+P9b
	9flg1zZl41MfrCmk4yJfxpS1+3o3FHgFs4betU3uIHQI+XKRXy7bXLeV5LNOsiuWN6nPqryGLvd
	4JRtYydYla/nc7sIUbDa6jXEVx6qxQCb3YVLHhHys6GQc5qI65pV6dBNEqr/PwiliItosga0WJU
	qNjZsWcnMMXHPhPBxHEbCZhSAdJpbs6Yk+EYUTBvZi6zg2GnAMsxwQfg7FWOEm3qhySs4T5DSR/
	XaAyCDibHIrRSVDM0FZp4+b9ihLDJZNzOf+Bkaq0yaOOtbGa1hfNULPs4kN3tOzFWWtUvixHYMj
	giAy9dPH4pGTna6ASxxpK3gnmGRBOPawmhWFHSnQQVwRKW7mMFzfyfuBdgF7quBFhBBGkZiQOGb
	I1LIpvlhtF3Mu06uXfANe3pB/qkWDpscbEh1dZdobnfzx9yIsooatDHQVY6M3ozzJTsHiblS5sJ
	j0XknQ2rp7qccfgj8Q1acz58e+45ws+BLcUtXOdvQbKcZuqwGBOpktARlCp4naGDt87BZchXZx4
	pSMAQp0r6DuX7pXkNuuBxZI88KXg7r4dbqRRFa63i+u8Koxolp1Gh97R7Us+szrFF7yD48KVAfU
	fyWmpGxs=
X-Received: by 2002:a17:902:fc8e:b0:2f0:6cc3:74ec with SMTP id d9443c01a7336-2f7722f82eamr106022445ad.12.1798184789905;
        Thu, 24 Dec 2026 23:46:29 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.10])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm126725075ad.37.2026.12.24.23.46.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 23:46:29 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: aacraid@microsemi.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: ips: Disable interrupts in ips_eh_abort()
Date: Fri, 25 Dec 2026 15:46:27 +0800
Message-ID: <20261225074627.35258-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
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

do_ipsintr() takes host_lock in hard-IRQ context, while ips_eh_abort(),
which runs in the SCSI error-handler thread in process context, takes it
with interrupts enabled. If the adapter interrupts the CPU running the
abort, do_ipsintr() spins on host_lock forever.

Take host_lock with spin_lock_irqsave() and release it with
spin_unlock_irqrestore() in ips_eh_abort().

This potential bug was found by an experimental static analyzer 
for concurrency bugs.

Fixes: e83b47309f73 ("scsi: core: Drop Scsi_Host.default_lock")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/scsi/ips.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/ips.c b/drivers/scsi/ips.c
--- a/drivers/scsi/ips.c
+++ b/drivers/scsi/ips.c
@@ -779,6 +779,7 @@
 	ips_copp_wait_item_t *item;
 	int ret;
 	struct Scsi_Host *host;
+	unsigned long flags;
 
 	METHOD_TRACE("ips_eh_abort", 1);
 
@@ -794,7 +795,7 @@
 	if (!ha->active)
 		return (FAILED);
 
-	spin_lock(&host->host_lock);
+	spin_lock_irqsave(&host->host_lock, flags);
 
 	/* See if the command is on the copp queue */
 	item = ha->copp_waitlist.head;
@@ -815,7 +816,7 @@
 		ret = (FAILED);
 	}
 
-	spin_unlock(&host->host_lock);
+	spin_unlock_irqrestore(&host->host_lock, flags);
 	return ret;
 }
 
-- 
2.46.0

