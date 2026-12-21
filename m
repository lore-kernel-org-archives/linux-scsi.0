Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861817;
	b=cVNcque9Mno0npfFGRVw/EJJDEaOU+6JpzZjT0xPLxsLDrSQsrQ6v5c2Ys8t1FaTLGux
	 2RMSAvSrQGS5lQmLzdnW6HTT9+le0buxSEH1Wdujp3C+AyC/lTibURB/vwvpahYgpViDa
	 cNq57xAXMmI+BqagsfxOnQ7bzF5qKiWvaD6oi8eWiCJWJyR5s9zDf09YpQLt9GmX11vjY
	 Nc792YJtxmStqgDZeOtS2uDKHaLdh9zQQFadvVXGm2cGCnXo67NS2j9DrRrWAOqBAq+Af
	 lcg6KFtOsynvHlhLLDDkH5LCQrYknubSS6AQSdWx3wDxNrbKAVCZWoEaqFiZ9zUKL3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861817;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K5yDGmAf9wWQb4Uqm1rUF4RDX6OS1rsseRU1m3yfdLo=;
	b=RS5pnOeBivTAI3psYtKIbbZAUpfAqggmAMqhECoI37JFr0qIbtpfMD76Q1FEUTM0KrjI
	 8kwUnWsQn8a/bWeJyRd/D3/I3KhFTHSzMM+cK8BAjOviwzMLAr0zJvLri7the6HEmi/qc
	 ZtzJ4Mbs7YgH5dhsm8J1FAPH5J2oyBpPL2VSwD/NniJrOhiqF0dAuiInf8U7bxeEvrXvL
	 otNHvcjHiJ7WExNyUz+BOKJ10dz8yEbItmwrrmGx0TgN+lu+LToxdrMnQ8mu85Fk6pzz1
	 XlayqAZrdpAWm89Z+lmcMP/r7iixocNfLPBg8kHBUxEhIK/ylf4BkmGBGYxsU3f5kyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qI4aYraO;
	arc=none smtp.remote-ip=91.218.175.88
Received: from mta0.migadu.com (out-88.mta0.migadu.com [91.218.175.88])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFE7606A334
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 14:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EFE7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qI4aYraO
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TJ/byitPzTzf3WTZtf9pZX6atMkWWG6z/gVJGiRsPPk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797861814; v=1; x=1798466614;
 b=qI4aYraOsPVSHhF4Ay0Q02swJOK7XkPwpkGQhGvpb37D19XB2hkdZnFJr9q0N4LPXj6Vh8EG
 CjJgDQGfVd/pCgijamIi/dpFleSayQ2JDaLe3d10MSVQ0VzIqCrcyvlFx5YIFTKCCIyevINWDII
 DCT0YcOhaOKrCsCTAwZ8eXXM=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id df8e8be9ad3036e2;
	Mon, 21 Dec 2026 14:03:34 +0000
X-Mizu-Trace-ID: df8e8be9ad3036e2
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Mike Christie <michael.christie@oracle.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] scsi: target: alua: Skip grace periods on LUN add and remove
Date: Mon, 21 Dec 2026 09:03:24 -0500
Message-ID: <20261221140324.66573-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261110-bug-target-alua-lun-gp-v1-0-127a46efdae9@linux.dev>
References: <20261110-bug-target-alua-lun-gp-v1-0-127a46efdae9@linux.dev>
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

On Tue, 10 Nov 2026 08:29:32 -0500, Qiliang Yuan wrote:
> Creating or removing a LUN through configfs attaches it to, or detaches
> it from, its ALUA target port group, and both helpers wait for an RCU
> grace period afterwards.
[...]
>   256 LUNs  before (ms)       after (ms)        change
>   add       3144 (3104-3175)  1379 (1277-1393)    -56%
>   remove    5222 (5165-5244)  3551 (3436-3810)    -32%
[...]

Hi Martin, Mike,

Gentle ping on this series. It still applies cleanly on top of v7.4
and of linux-next, which has the kfree_rcu() change for the target
port groups from 7.5/scsi-queue.

Any comments would be appreciated.

Thanks,
Qiliang
