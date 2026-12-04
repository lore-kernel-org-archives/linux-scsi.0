Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373345;
	b=pFhXhwyFhq7hEPxD5JPTPTHjYYCPybuFAKZokFH1LE2hKeUOV/VBjbSgv/W0zII7D7ZU
	 dv0gFeTx8QLUkcP3nwheraFm9dD2ITZWYxGtFZnODb1xlzU0L0DtKybKhn01CqHjxTbFf
	 k1NiWLLCcmhMcJ0LiC5jk78EfOxEZD3bxrEooV7pv8WJ3ujn3QrWLqJnQBDnqSbqsdGCW
	 Rk421/GGuE91W6SctBk2CLMsAs4cJ13SjtyitijHKJrunGCV24Og5Q/002EkOet+rnaBn
	 7/FTc60fandjegtrka6TwR6aPwDTJQwhK+smNu5rlu5zrsVZOJWEJA8wc7qbDyTFbhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373345;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OC8i8uNprBQPle4qYqwjKVHfV/65+uFjshRFC9uszjo=;
	b=zg3RqF88sEvhxqVI6+hmRWwqiXVjfTudeHbUkEkb1rtTRm5Fzbya8HZY5s/6ZhgPZEn4
	 zDs8CfVXRyZ8jF8rjo0SxT1Jd3ya8Wx0aXBG/cJGBYoKuqtCCUdeHT6VIBgcw1gE5jTqn
	 9Lkmh9ZowIGNU+04razJgLCYv9gBdkdwbMhLu2CORPpyB8jMr8UA0cv602ab0u5qaXuSh
	 /eBi52+YJxEHPCPbADI/ZN6t5x9qPvw5uTaB+a9VBuqFFLeOyitO5OmGd2euHglO5xeBX
	 3+pKV0RAsnH+eGUdZMjDrZYIRmr/jS5r+2qk/OlsFekw0FwVOISVtRh0IV5B1BZqbuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ew5SbFN+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3931B606A334;
	Fri,  4 Dec 2026 08:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ew5SbFN+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796373344;
	b=2quBSkPBqgz7nYGhfT8WbV4AEjRVCr+sv3cb1KFAE71Lh9mFr9p6ui4ijsTnXCyGw1dB
	 pmaB6+EtM9uvXSAEQSYhkaKRDLF3KhCg8MEvSYhJ+aVe514Ab2C388JNWfze4TIin+Q0O
	 vlCkrX3vvZaCbGxbqpWgEDkgHbuUtKHLDg0KtY8Xk+x30FhroTdKy8xrVBXlOF+qYulES
	 AZukwMUsIuZ/0NaPqAQtN9ubZnOufa/JJc3ZVJGMy2H5c1VismGfL6REt+sobl8aq7vtR
	 o9oSrwCptvcI88AACAoTxUp54RliSKypVsJatcyozWg0Rm33S2XGztM+4jBbCQdC/QQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796373344;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OC8i8uNprBQPle4qYqwjKVHfV/65+uFjshRFC9uszjo=;
	b=w+vFTiL5t3fB53fC5F2bD3sT/ssdv7ZV6l3oT4hgUOy63jmINceQ+a4x7XXxzEuHn3Ja
	 RbdDhqS1c0GDP8cTlCYbyB/kX7C1kHwegjMF70D4o68m5qZJMoEXmw+g7QM3fFWySGTCN
	 6zEMzgI8wLTruwOOyAtDciPgBHcGaJwDXsFMv7gacrU3ZJdgS9dMhMocauRwdDhO1+6Jg
	 d9cZ/bBTeaIkLa0B4fEdL6wjKeGcB9UYdBXZQ8GF3TLlLUV6y9Ie4rRMXNPfUGcpllojU
	 9DB1x9eEAZPGMfsUtTg61Kmq1uJF07MVYuKE0bhSiGE1Rv3/1u0WAnQLP5gSXix575w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F32B31F000C2;
	Fri,  4 Dec 2026 08:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796373344;
	bh=OC8i8uNprBQPle4qYqwjKVHfV/65+uFjshRFC9uszjo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ew5SbFN+MFvTWe6GmC0SlODau9mTZatPRIBqOGMfR/3RQ2e0pBvBnGqWsdi3E0+XA
	 JgQC3xtPeWYwjIyvPfVFa26b0sWErpHMQBhpzC+vEkn8JAy1rHxF1AMyT7LP989Xsy
	 LIqEqUan22sY2FLIqxLcTrAr07GGn1NEN/J8nvCV4aWWbFVHFB2utLtT9efmcHHtI8
	 T8xmUkwhI45IRwT783kMck3xTVce0gEFSz87AJiVlQriwSvvAUON8ah+CXdIESB4Zx
	 RRdrQm8v9A2jG4hyrKqmVP6zGLidGN/4R/oY3iXyYb3XwrH8JftIO374ydtr9pB4PZ
	 x72zDrkIRirFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 542A64D9CF;
	Fri,  4 Dec 2026 08:35:43 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Fri, 04 Dec 2026 02:35:43 -0600
Subject: [PATCH] scsi: scsi_debug: Check mode page header length in
 resp_mode_select()
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-kbug-n025-v1-1-87d584ce6da5@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAF97EmsC/yXMQQqAIBBA0avIrBN0wIiuEi3SxpoCC60Iortnt
 Xzw+RckikwJanFBpIMTLyFDFwLc2IWBJPfZgApLrbGSs90HGRQa6bV16CyhQQW5XyN5Pr9X0/5
 Ou53Ibe8A7vsBA7M3lG0AAAA=
X-Change-ID: 20261128-kbug-n025-f1bc2cbe2520
To: "Martin K. Petersen" <mkp@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796373343; l=1904;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=4M1tbkondlAhLPfqNdomJ/73vufzbVe17XOzcfVyx7Q=;
 b=Xk1A+6hgLzJKHRcpd1loRk47CTVkCAwebdAlYsEItCgGDIwnLqvQ8Nt918WkMdV8aUJwcATcZ
 EtR5q9TgF9ADPKhN0nJp2ad0MfbOCYqPVn6wPGqb0iFA83kKsbp37Qb
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

resp_mode_select() only checks "off >= res", which covers arr[off].
The page length is then read from arr[off + 1], or from arr[off + 2]
and arr[off + 3] with SPF set. For MODE SELECT(10) the block descriptor
length can place off at 509 to 511, so the read goes 1 to 3 bytes past
the 512-byte stack array. The command result is not affected: the
following length check fails in any case.

Check that the 2-byte page header, or 4-byte sub-page header, fits in
the parameter list before reading the page length.

Found by a static analysis tool.

Fixes: 231839102b54 ("[SCSI] scsi_debug version 1.80")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/scsi/scsi_debug.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/scsi/scsi_debug.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index c5c4312e23aa..a3af80524ae5 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -3257,6 +3257,12 @@ static int resp_mode_select(struct scsi_cmnd *scp,
 		return check_condition_result;
 	}
 	spf = !!(arr[off] & 0x40);
+	/* The page header must fit before the page length is read from it */
+	if ((off + (spf ? 4 : 2)) > param_len) {
+		mk_sense_buffer(scp, ILLEGAL_REQUEST,
+				PARAMETER_LIST_LENGTH_ERROR);
+		return check_condition_result;
+	}
 	pg_len = spf ? (get_unaligned_be16(arr + off + 2) + 4) :
 		       (arr[off + 1] + 2);
 	if ((pg_len + off) > param_len) {

---
base-commit: efd68f17acca65f581b9f2fa9ba50c8643ab544d
change-id: 20261128-kbug-n025-f1bc2cbe2520

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


