Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412150;
	b=R7KUeEDWfOpD7L175TaE10vIf2AD0yAt6YjekLMgbkPWuPGJTfZGUz2X0U6j7fZWoNVC
	 DK/raEnNYwiSPKAd7fK2ShUWyu87wv5t8pS8ud02djWSjLZx3F5j36Q7tyI9hBQTNWGSX
	 rt2oZiy6UM7aiRaefC/J9aIcSBIVS38o9Hp1K2KTPdK8PvAp+fxFqwabaiY+q4MtbW63s
	 V7l7obQqGekSm8n+uOnJ+ssEuQBmGo+DSKv8JDTtum73Z9UyA2oUBHpxOyiOElrr7vJ/d
	 22vIkpmR6eKZki+rJrBNInlyfT/rBeAF459UB4tjphnSAO2wpFMnfFox9TbsmK4G9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412150;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w+W17zlRasiFpdQbLlLBc02sLHHmWp3jnJ3JnRRfGOg=;
	b=JPJuqiOE9sO5ynZWHg2Cx3HMBcw96aeRfJq2sa9MlnhF9DUwb+UqJlrP2Ev8lWut4MjZ
	 C1Bap8vo71t3Pj66goBc5UTggP5Kwhd0XEnUjlgUsy7ODs5clh73btC9zM3Pgw1OKtsja
	 d+tiS/Q5hQ6AVkZpd+3Y3hqGnbk6oPBiPQbHYz1MwkeC3LsfAUC4dzbYMgJ3NQaZTihm1
	 o9dNt84SojH5axpaTTnRfjULV81OtTnOjnKi6AoR6nZ5AJmVw+YR+aP/nRRIxJ1fT7vLJ
	 Ucgmx4pE5TBgQngq0FoBD+rUAxonos5x9KbkgZO7bQTmDBebZwcvSvnldj8JmzhxEPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBqhe3wx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB026606A320;
	Wed, 16 Dec 2026 09:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBqhe3wx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B90681F00936;
	Wed, 16 Dec 2026 09:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412150;
	bh=w+W17zlRasiFpdQbLlLBc02sLHHmWp3jnJ3JnRRfGOg=;
	h=From:To:Cc:Subject:Date;
	b=KBqhe3wxkWixbdM1TVywlICzQv/8WIU4Iwq1EBhvwt5ThiKqxu1Lk/PtoBfYIoVvC
	 +tk2lW6DRJMlG3wfV6LRR6ZPSMZ6C/ytZ7O7IudXRE3qy2bFUyFOTiBzk6D57hzRqm
	 MxdlHS04QgxKb5Kfj7bKQju9v534jDS+s8bE2B0BPUE3e7Rt9yFSS0IoNXMxXfz+e9
	 JdqCyz/9rkaicBTKlexcstqIwrntnq2wjb6EDYMXID239VxBTZWuCeGeMmRSgoV+Vq
	 tXwQga55FeIX+T3kTrNbZXW4kb4n4M0ZnrP9SuBJtZFk8SbKC5jFw9G2Favi5AF1dq
	 BmmbaDc0ASREg==
From: Geert Uytterhoeven <geert@kernel.org>
To: "Martin K . Petersen" <mkp@kernel.org>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	John Garry <john.garry@linux.dev>,
	Hannes Reinecke <hare@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH] lib: Make LIBMULTIPATH invisible
Date: Wed, 16 Dec 2026 10:09:05 +0100
Message-ID: <1e0a30d0d022221b407e7befd6b27bfdd7735ef1.1797412016.git.geert+renesas@glider.be>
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

From: Geert Uytterhoeven <geert+renesas@glider.be>

The multipath block driver library is used by SCSI multipath support.
It is already auto-enabled when needed, so there is no need to make
LIBMULTIPATH visible, unless when compile-testing.

While at it, change its summary from all-caps to normal capitalization.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
 lib/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/Kconfig b/lib/Kconfig
index 3580bab7c2b11134..591af15b42be23fe 100644
--- a/lib/Kconfig
+++ b/lib/Kconfig
@@ -632,7 +632,7 @@ config MIN_HEAP
 	bool
 
 config LIBMULTIPATH
-	bool "MULTIPATH BLOCK DRIVER LIBRARY"
+	bool "Multipath block driver library" if COMPILE_TEST
 	depends on BLOCK
 	help
 	  If you say yes here then you get a multipath lib for block drivers
-- 
2.43.0

