Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359910;
	b=iCcYXEnATvrk8LqnXlF3OcHde6wOl7rG27w9EV8zvFvWsEHUjV2TpmbTAUlKJTJs4Byj
	 vL2k/Ly5rzZe22fLksgjmNd5ljS/ba541Q5gYPhlzMkQ20JftgN8lcyCYtqOnvExJr3P8
	 vk1TvN92xy5L7xnrq7UD5etP+noqpcFrtLJcP+5bXBQa2uy/EgMqYLxeljjDzHjdTIuJJ
	 8x8f0V6ywEz+//ucXgEz2s0+vUsxva/ND3FRzLI45gsf5f2+dp9dQI/ao1YT1CiB6T+1b
	 dPsKv8KSUiPNMx5KyBsWIXs9nzfOn7AGf4ElNES0c2xbiptZRXDRLOttS/3uSHTwn0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359910;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=zerY6/cArJRh7ngTkJkl/557KzuomS8BD75JwQOV9qs=;
	b=4GHsG3EWwfcmYvTXdvT7G5KqqUkZMsCgmnkjT7OJfkWVgdq5mikP60hmxgGWAle6bSc5
	 Svf7PgJxmSMp8Fhpuhqyy4sFV6hdztPr+FRz82cJL8wJK0RbLe33rawMNNXo19IyMoBsp
	 yhdP/eggaMKdgFOTiZsu5ZKwsT8eawLA+94pPHGUblfoDONfyUoSl0TlgHgBa4BjeGvFL
	 HFYo09/EKXqMJBThsOC3pQSo7ITD+auJihj2LpHYKriz5BZ7furk30PFFu12Bm3FchQHV
	 oiUh87iS8ATK6YY6QwYnK+6EGVKL8cyVCS8v6evFDL0jxpzjHteZvAFGwXBAhHr5yLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=I9y3JWou;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D786606A6B2
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 04:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D786606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=I9y3JWou
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ze
	rY6/cArJRh7ngTkJkl/557KzuomS8BD75JwQOV9qs=; b=I9y3JWouh0gKR+F6mW
	dGHQ7JlsQs7GwDP1YiKKEhYkqoH0OW4KndbEAtm022iNz7nBGpNnxyGIBp2Wa7CM
	Idto+Vn6uJQqrbhJWcHf57KqEFNlhS6S+754uQuxSytnFteB5+HUM4YKcyX+DtNn
	tLdA12NwU0Pg2iN369zYb2Gks=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgA372+nRhJrYsEkIw--.21891S2;
	Fri, 04 Dec 2026 12:50:48 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org,
	bvanassche@acm.org,
	anish@chelsio.com,
	manojmalviya@chelsio.com,
	davem@davemloft.net,
	kxie@chelsio.com
Cc: linux-scsi@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] scsi: libcxgbi: Free the socket on error path in cxgbi_check_route6()
Date: Fri,  4 Dec 2026 12:50:46 +0800
Message-Id: <20261204045046.1447268-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PCgvCgA372+nRhJrYsEkIw--.21891S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7GFykZrW5Jw1xWrW7Jr1rXrb_yoWfXwb_Gw
	s7uF4xJr47Krs5G3yxG3yfZF9FvFZ2vFy09F1Iqr9akrWrXryIgr18XFn8Jw45Ja1DGa4r
	Jw17Zr13Crs7tjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRt18BUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7QgbiWsSRqisXAAA3Q

cxgbi_sock_create() allocates a socket and cpls. If later address
lookup fails, this memory is leaked. Free the cpl buffers and drop
the socket reference directly.

Fixes: fc8d0590d914 ("libcxgbi: Add ipv6 api to driver")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/scsi/cxgbi/libcxgbi.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/cxgbi/libcxgbi.c b/drivers/scsi/cxgbi/libcxgbi.c
index b0bffbc38183..c77a01cdda24 100644
--- a/drivers/scsi/cxgbi/libcxgbi.c
+++ b/drivers/scsi/cxgbi/libcxgbi.c
@@ -820,8 +820,10 @@ cxgbi_check_route6(struct sockaddr *dst_addr, int ifindex)
 		neigh_release(n);
 
 	ip6_rt_put(rt);
-	if (csk)
-		cxgbi_sock_closed(csk);
+	if (csk) {
+		cxgbi_sock_free_cpl_skbs(csk);
+		cxgbi_sock_put(csk);
+	}
 err_out:
 	return ERR_PTR(err);
 }
-- 
2.25.1

