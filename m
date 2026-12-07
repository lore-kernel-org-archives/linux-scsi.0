Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634476;
	b=Wqx0jXfdvJstkIAjLcEAA9/PUB0Wt2fVziGEHm/qnJTIJot7jcq+65bmO0UBCtKH94Ig
	 XHCADaVFvr/YTa4nzbza47NjgIxdzt8qPnrICSi7MtKGIh8gBGYUPziicsqLpT1n8PBqZ
	 EiIQ/JjDSblK5mN9Ihgi12pEW484rEJWinnvgOUpqHNVp+0Mlrb7afMRdTIv7S/t1JOsb
	 SxD52XHn2dbo+fAgAOWHemvpo9wWdBY0HSVgOt+1MfyuKyeuusWoqdBkDUqzOo1phrw7U
	 DNBS1FshegTjlxueUCJsuNLUTzLx25FoQYJMJL44FAIlts4LsK6PcNB5BClOMu/oY5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634476;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S4gzFg/DBdVWZd27gc3hgi8eC2TYyIepZBQ11bQVYLk=;
	b=hgrYiPd8LiK1GqJKH6yaBKEZY0u9Vy8ItQex0bE5c5CbdJnHe/afJi4YrEVO5UzhoYv2
	 UzQGYDSaaaGsNwGE1VuSaY3iDN1+lt7qFi73zt9WIvm8wx/z2gfPFGYFQ7trVONsLWxm+
	 Z2yxjxF3cFFid7+tyTwsId0Y+UHVUUql4u7/udBVvIox9UacAdJCTIb42OVJv/t+y2SLN
	 Ei8YfztM9DZmHi9GOvbQZp095QrzNil5tyuqN0R64Asx4N4gEbS3RmnGCDjLMTzIqvEpD
	 wWQ8Yg9Bc0TBaeQf/gaW+GQzkAhxe7apCvKxI3g6cCEUGTqBcRI29aUrtvCXzsfhwJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B369B606A32D;
	Mon,  7 Dec 2026 09:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B369B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: a9b4fd28f21d11f19a56ed5b684f684d-20261207
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:b59458e5-807d-497d-b76f-910ee49efa2b,IP:0,U
	RL:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:f9e92a04126c570a5feb6aca1905b273,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:5,IP:nil,URL:99|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OS
	A:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_ULS,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a9b4fd28f21d11f19a56ed5b684f684d-20261207
X-User: wangyibo@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <wangyibo@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 307094967; Mon, 07 Dec 2026 17:07:44 +0800
From: Wang Yibo <wangyibo@kylinos.cn>
To: Jens Axboe <axboe@kernel.dk>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Ming Lei <ming.lei@redhat.com>,
	David Gow <david@davidgow.net>,
	Keith Teeple <keithrteeple@gmail.com>,
	thanhnguyentuan2007 <thanhnguyentuan2007@gmail.com>,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] lib/sbitmap: test that free() clears alloc_hint and ws
Date: Mon,  7 Dec 2026 17:07:40 +0800
Message-Id: <20261207090740.1103541-1-wangyibo@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203093139.283431-1-wangyibo@kylinos.cn>
References: <20261203093139.283431-1-wangyibo@kylinos.cn>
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

Bart Van Assche's commit ddca9a368588 ("sbitmap: Clear alloc_hint and
ws pointers after freeing") made sbitmap_free() and sbitmap_queue_free()
clear the pointers they free, so that repeated teardown is safe.  Andrew
Morton asked for the sbitmap KUnit suite to be updated to cover this.

Extend the suite to check that sbitmap_free() clears alloc_hint and that
sbitmap_queue_free() clears ws, including a second free of each object
to pin down the idempotency that the scsi error-cleanup path relies on.

This patch requires ddca9a368588 to be present in the tree.  The
assertions before the second free make a missing dependency fail cleanly
rather than passing a stale pointer to free_percpu()/kfree().

Link: https://lore.kernel.org/r/20261202112938.a596225d374bdf002bd1ad81@linux-foundation.org
Signed-off-by: Wang Yibo <wangyibo@kylinos.cn>
---
 lib/tests/sbitmap_kunit.c | 43 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/lib/tests/sbitmap_kunit.c b/lib/tests/sbitmap_kunit.c
index 284dcb5..c54e904 100644
--- a/lib/tests/sbitmap_kunit.c
+++ b/lib/tests/sbitmap_kunit.c
@@ -45,6 +45,7 @@ static void sbitmap_test_init(struct kunit *test)
 	KUNIT_EXPECT_FALSE(test, sbitmap_any_bit_set(&sb));
 	KUNIT_EXPECT_EQ(test, sbitmap_weight(&sb), 0U);
 	sbitmap_free(&sb);
+	KUNIT_EXPECT_FALSE(test, sb.alloc_hint);
 
 	/* An explicitly requested shift is honoured. */
 	ret = sbitmap_init_node(&sb, depth, 3, GFP_KERNEL, NUMA_NO_NODE,
@@ -285,6 +286,46 @@ static void sbitmap_test_iterate_set(struct kunit *test)
 	sbitmap_free(&sb);
 }
 
+static void sbitmap_test_free_clears_alloc_hint(struct kunit *test)
+{
+	struct sbitmap sb;
+
+	KUNIT_ASSERT_EQ(test, sbitmap_init_node(&sb, BITS_PER_LONG, -1,
+						GFP_KERNEL, NUMA_NO_NODE,
+						false, true), 0);
+	KUNIT_EXPECT_TRUE(test, sb.alloc_hint);
+
+	sbitmap_free(&sb);
+
+	/*
+	 * alloc_hint is a __percpu pointer, so test it as a boolean, as in
+	 * sbitmap_test_init().  Clearing it makes repeated teardown safe,
+	 * which is what the scsi error-cleanup path relies on.  Use ASSERT
+	 * before freeing again so that a failure stops the test instead of
+	 * passing a stale pointer to free_percpu().
+	 */
+	KUNIT_ASSERT_FALSE(test, sb.alloc_hint);
+	sbitmap_free(&sb);
+	KUNIT_EXPECT_FALSE(test, sb.alloc_hint);
+}
+
+static void sbitmap_test_queue_free_clears_ws(struct kunit *test)
+{
+	struct sbitmap_queue sbq;
+
+	KUNIT_ASSERT_EQ(test, sbitmap_queue_init_node(&sbq, BITS_PER_LONG, -1,
+						      false, GFP_KERNEL,
+						      NUMA_NO_NODE), 0);
+	KUNIT_EXPECT_TRUE(test, sbq.ws);
+
+	sbitmap_queue_free(&sbq);
+
+	/* Assert before freeing again so a stale ws never reaches kfree(). */
+	KUNIT_ASSERT_NULL(test, sbq.ws);
+	sbitmap_queue_free(&sbq);
+	KUNIT_EXPECT_NULL(test, sbq.ws);
+}
+
 static struct kunit_case sbitmap_test_cases[] = {
 	KUNIT_CASE(sbitmap_test_init),
 	KUNIT_CASE(sbitmap_test_calculate_shift),
@@ -294,6 +335,8 @@ static struct kunit_case sbitmap_test_cases[] = {
 	KUNIT_CASE(sbitmap_test_resize),
 	KUNIT_CASE(sbitmap_test_set_clear_bit),
 	KUNIT_CASE(sbitmap_test_iterate_set),
+	KUNIT_CASE(sbitmap_test_free_clears_alloc_hint),
+	KUNIT_CASE(sbitmap_test_queue_free_clears_ws),
 	{}
 };
 
-- 
2.25.1

