Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669501;
	b=YGGwxGyvjGMD6kvpBJ48neV7QY8vDPQmQPVf9ucIStUjbkbXEMy1GFwswdi7LAHFq4nt
	 jNtx1ZiiN7FQDtnCuJKQSvFNsYJ1rh53tGkM6lbBzfTCOZJae5MPozN8Q1ijf0w+lN380
	 4x8ZaQfgmp79zY4fE+qYkeBi5G9IleL8ZW2WWzJgjip0jPwQnOz0BejHcHsWTpqrMuMhc
	 qHz+/VtmtzTFKqzA0atz8qPWuTz+SIMzvU2mZv3agh+iMSox2b06gI1kvDIExUe5dEHVF
	 BAtdqiGNOytS089sYeAfeI3Ih/qidMXJq5ukTKFoKov9Ij2TqDMbrfOwb4nhxiO5d7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KVVhwuhbvviClA6ue8VPI1V/kLw6+daQV1AJqnYPdV4=;
	b=sNN2/vLtD3jiTTvadECxZLFutxK33OB9FoZjURraSA7/fdGpRXmhBEOak8HWgm7uBY6r
	 QK7HN1x5fzdvseTkDtVRMMN5wIKDH6bYiLlbgi1IeUapO9s2u58GhgZl/m04+mYPWnDQC
	 oBebB1IqMsbaBYJSuNgxHDVSd7OhgGT/raoSLERlY1atAnKpW6sMQC+DHrB+nakgkoadE
	 5M5U4B+ANn8oNHqBfHxlDBQS+Q/Y8WHTE1c4M6dY4RrZVr/dplBqFIhtmV+W1/HtQx+M/
	 /5s7uNSed0CBqgygbP3vxjPPCHaWyxAFgFQ2qe8MXuDtlygu6qGwgqaMpQx4nRhFybw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=nPnHAXiz;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 979A4606A31D;
	Mon,  7 Dec 2026 18:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 979A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=nPnHAXiz
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jjrmW73xmz1XM0p5;
	Mon,  7 Dec 2026 18:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796669494; x=1799261495; bh=KVVhwuhbvviClA6ue8VPI1V/
	kLw6+daQV1AJqnYPdV4=; b=nPnHAXizTChZ/Dg4ql5oSKcquLbCq6hENhcFw4SR
	tnt9nGvBP5FsGB6sKVRbJc780/9GNv2qTRAXYlm/y8xTHDayGl+P5XwiO5qtoNmT
	+fkaZOXHf7nz8ohLD3NT06o1WF5k9BSheDYa+NJFNQcaKIMAxIwF2Lh7E+5Ywn19
	4C5cMeJmLtQc4zUIAO27TPjk6n6carCCUDojtjgktSJblrAFeD8p5Gb0VDzwP7CO
	VEikoiLiIHRv5EzDp58FbIa6UOk/+gDH7vaECX8sprvRGDtovSzT8zDnqL1+KauD
	fDSC1sntBzJLEAbpx4gaO2YLLAS4u2Zyd4QAK9HIjIwmyg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id H_3Zkmk6sEdg; Mon,  7 Dec 2026 18:51:34 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jjrmQ2c1zz1XM30h;
	Mon,  7 Dec 2026 18:51:34 +0000 (UTC)
Message-ID: <51cba96f-9ee0-424a-9631-d63790025c5b@acm.org>
Date: Mon, 7 Dec 2026 10:51:33 -0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] lib/sbitmap: test that free() clears alloc_hint and ws
To: Wang Yibo <wangyibo@kylinos.cn>, Jens Axboe <axboe@kernel.dk>
Cc: Andrew Morton <akpm@linux-foundation.org>, Ming Lei
 <ming.lei@redhat.com>, David Gow <david@davidgow.net>,
 Keith Teeple <keithrteeple@gmail.com>,
 thanhnguyentuan2007 <thanhnguyentuan2007@gmail.com>,
 linux-block@vger.kernel.org, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261203093139.283431-1-wangyibo@kylinos.cn>
 <20261207090740.1103541-1-wangyibo@kylinos.cn>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261207090740.1103541-1-wangyibo@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 1:07 AM, Wang Yibo wrote:
 > Extend the suite to check that sbitmap_free() clears alloc_hint and that
 > sbitmap_queue_free() clears ws, including a second free of each object
 > to pin down the idempotency that the scsi error-cleanup path relies on.

The SCSI error-cleanup path (scsi_alloc_sdev() ->
scsi_realloc_sdev_budget_map() -> failed sbitmap_init_node() ->
scsi_device_dev_release() -> sbitmap_free()) does not call
sbitmap_free() twice. It relies on sbitmap_init_node() clearing
sb->alloc_hint on its kvzalloc_node() failure path. Testing repeated
sbitmap_free() and sbitmap_queue_free() calls is still worthwhile, but
please reword this (and the comment in
sbitmap_test_free_clears_alloc_hint()) so it describes the SCSI path
accurately.

 > This patch requires ddca9a368588 to be present in the tree.  The
 > assertions before the second free make a missing dependency fail cleanly
 > rather than passing a stale pointer to free_percpu()/kfree().

Please drop the dependency sentence from the commit message (or move it
below the --- line if you want a note for reviewers). Commit
6a810e54342f ("lib/sbitmap: add KUnit test suite") in for-7.5/block is
already built on top of commit ddca9a368588 ("sbitmap: Clear alloc_hint
and ws pointers after freeing"), and the bare commit hash here triggers
a checkpatch.pl error. Explaining that KUNIT_ASSERT_*() guards against a
double-free on regression is clearer and stays relevant after merge.

 > Signed-off-by: Wang Yibo <wangyibo@kylinos.cn>
 > ---

For a v3 (and v4) patch, please include a brief changelog below the ---
line summarizing what changed from the previous version.

 > +static void sbitmap_test_free_clears_alloc_hint(struct kunit *test)
 > +{
 > +	struct sbitmap sb;
 > +
 > +	KUNIT_ASSERT_EQ(test, sbitmap_init_node(&sb, BITS_PER_LONG, -1,
 > +						GFP_KERNEL, NUMA_NO_NODE,
 > +						false, true), 0);
 > +	KUNIT_EXPECT_TRUE(test, sb.alloc_hint);
 > +
 > +	sbitmap_free(&sb);
 > +
 > +	/*
 > +	 * alloc_hint is a __percpu pointer, so test it as a boolean, as in
 > +	 * sbitmap_test_init().  Clearing it makes repeated teardown safe,
 > +	 * which is what the scsi error-cleanup path relies on.  Use ASSERT
 > +	 * before freeing again so that a failure stops the test instead of
 > +	 * passing a stale pointer to free_percpu().
 > +	 */
 > +	KUNIT_ASSERT_FALSE(test, sb.alloc_hint);
 > +	sbitmap_free(&sb);
 > +	KUNIT_EXPECT_FALSE(test, sb.alloc_hint);
 > +}

Please also check sb.map here: KUNIT_EXPECT_NOT_NULL(test, sb.map) after
sbitmap_init_node(), KUNIT_ASSERT_NULL(test, sb.map) before the second
sbitmap_free(&sb) so a regression cannot pass a stale map pointer to
kvfree(), and KUNIT_EXPECT_NULL(test, sb.map) after the second free.

 > +static void sbitmap_test_queue_free_clears_ws(struct kunit *test)
 > +{
 > +	struct sbitmap_queue sbq;
 > +
 > +	KUNIT_ASSERT_EQ(test, sbitmap_queue_init_node(&sbq, BITS_PER_LONG, -1,
 > +						      false, GFP_KERNEL,
 > +						      NUMA_NO_NODE), 0);
 > +	KUNIT_EXPECT_TRUE(test, sbq.ws);

sbq.ws is a normal pointer rather than a __percpu pointer, so please use
KUNIT_EXPECT_NOT_NULL(test, sbq.ws) here to match KUNIT_ASSERT_NULL() /
KUNIT_EXPECT_NULL() below.

 > +	sbitmap_queue_free(&sbq);
 > +
 > +	/* Assert before freeing again so a stale ws never reaches kfree(). */
 > +	KUNIT_ASSERT_NULL(test, sbq.ws);
 > +	sbitmap_queue_free(&sbq);
 > +	KUNIT_EXPECT_NULL(test, sbq.ws);
 > +}

Since sbitmap_queue_free() also calls sbitmap_free(&sbq->sb), please
assert KUNIT_ASSERT_FALSE(test, sbq.sb.alloc_hint) and
KUNIT_ASSERT_NULL(test, sbq.sb.map) before the second
sbitmap_queue_free(&sbq) call (and check them after init and after the
second free as well).

Finally, commit ddca9a368588 also changed sbitmap_init_node() to clear
sb->map and sb->alloc_hint up front before the depth == 0 early return.
Consider adding a test (for example in sbitmap_test_init()) that
poisons a struct sbitmap with memset(&sb, 0x5a, sizeof(sb)), initializes
it with depth == 0, verifies that sb.map and sb.alloc_hint are NULL, and
calls sbitmap_free(&sb).

Thanks,

Bart.
