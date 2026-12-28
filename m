Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439772;
	b=1QdFu/CpylkRW1QRgqSljPXnuAl1U98NT+1NDpMKCmXsGJaxJOxGhmjVHNg2dOKBcXJl
	 UB0MkEhguHFPXGrRfv6VaMPsG9pUj0PZbDYo86xgDScHji6qE9hEgn7VzomQzeRW8ZDJv
	 C4he6E8H7z/D+1z2vXbTeno1pneAIJ7v4igwQLqaSK+pnRA7HATzzx/Ue+fAtMVN6F6uY
	 HuW/5ulYGUgNeTrO9d+ULYjfVoouy1LTaXkGZaWvsOQEaZqYzN+VDDH7y7tq65/xJ6yQg
	 9gpcKVeh3uzjKnltwQQNfPKHjJxwWxlyU62MxJtoq9TyrhrAAQyif8OGITC6+B6Q5zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439772;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iAPtjihiTkSL7EQSE6xCmY/OH3cO63/g472pTSEK6Oc=;
	b=ln3RBRjmu3C+FhpOtT0H2yi0q8H0Sh34cpDcANqG+tfm9alWkGyWJSgdaOQccwuZe04z
	 eMSXHFVCAw4Y0cEUMKSkDxqx7pXAAXLfuu8pkXPMzveBmifbPqvZiofNhAXoMDeb9R43w
	 9ua5pB89NhdAvbrCqvmIw2wmhPeCkGX1oAsE8Ds7XOEumahy07xisAfuD7al+PMoBkQB4
	 jZNeBR3aH7fR6fzsgjmwqhEneL5S4wXj6iLRQlQ2l1rYYtWEs0ukaOVKNlizWX8ga/i1H
	 ysCvomvAP2jEabTOWVvoitIDMfzt/fRbwLwxJYYvq5nMFMeLA4qUWwle/bALB9ja9pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSHkme6P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0D3606A31F
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 06:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSHkme6P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 782FA1F000D9;
	Mon, 28 Dec 2026 06:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798439771;
	bh=iAPtjihiTkSL7EQSE6xCmY/OH3cO63/g472pTSEK6Oc=;
	h=From:To:Subject:Date;
	b=lSHkme6PobqX8XM7u5gJmXvsss2N+5Z7kzLKJr/6dRTUE4hyvccXm3Czkx2QJxElN
	 HCYCk2LqySjjc2rpDCIDJnZiWu9+DtjXqxs4/214aWDsOjSkA2daTEfbO5Wu7xX4vZ
	 08HLkvr8Yeao72rcofNkcScA7753VfaksXPwIJ2HyJUUzVnapQGmz156DQwnMOct53
	 qbJpwpVsUm16BZEYiTLV1sdn4QaOnmMmE6k3zSv9FuEUmNo/zZ9z40cn1WcGt1Ylug
	 WB2vhN5OGlxvvP7EJiYwta4forZ/kZatQ3xvQFh5ndIl22UZl6rdzmGPJZ2Pg/JIe1
	 LRqurcFbVWKAw==
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH 0/2] Depop support fixes
Date: Mon, 28 Dec 2026 15:36:06 +0900
Message-ID: <20261228063608.168096-1-dlemoal@kernel.org>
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

Martin,

A couple of fixes for the depop support. These are not really fixes bugs,
but rather improve the solidity of the support if something goes wrong
(e.g. error on scan) or changes at runtime (drive config changes).

Damien Le Moal (2):
  scsi: sd_zbc: always revalidate zones if depop support changes
  scsi: sd_zbc: ignore depop feature if modify zones is not supported

 drivers/scsi/sd.h     |  10 ++--
 drivers/scsi/sd_zbc.c | 115 +++++++++++++++++++++++++++++-------------
 2 files changed, 87 insertions(+), 38 deletions(-)

-- 
2.56.1

