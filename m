Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405391;
	b=HiKfLNjVmWOxOQbW25f2XHv5n1gvY/xTEq50BbChXur0zpIxFVHtCl82q/3kMaO9d0km
	 2kRnOYcBpzxcud8UdfRhPVAQFYFkULtdDAkyV0N4HOfPZOW5w8zQJRa+RkOf2mKbtGBT1
	 gi5V7EUoXH0bQv1ljZ9J9frHhKvrexbGa6RbTrb0pdk4JOUzP0w6NPF32LbGeZwlY3TET
	 b5m0f+K5SJujGq4ZzWsrkcgRP9hOUUnLzoeVUnUCP9OSVkF/NkusWjUq94DOdjPlqM1L8
	 MNLg3w9P3f4MDgQgN6Iq/sfee+HcmiBxkQiYvvJroWqlqf2yTgxyffILJqt1dJusHEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405391;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=zq4FEEcrAjKmVi73l5JiCKNd7Sgg9rh9aVoWuzEPPgo=;
	b=zKPX3khJkyOWCIQDsqMj+J4Qw9RAeqI65tIKAx16RsLZshtBR03ntNy9T0EcvAH9qAm9
	 m59GrA2yy1bG775cP2mDwN0VU8Sk/LhE/z4h5zHR/O2i7g7UHUABGgSBe0zaXbQdAmyBR
	 Msadzt4Na19cAgYAMu64UDk3hP2Y/REGudAhqqZWoYh6W2T3t3GN7ROxnXWMEmpWJqd66
	 GPPayuWllyFACg+ofCbgbWc2N2draNpI39M4vV0KVJgj2tEMVtNZH2XWCiJV9li0P0+6E
	 u9YFWrEnqANxLa9RXauqJXx2jWbaWINR7JrY4S72cjzVO+XDytRJXxQFqFUH5jr/T2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lac651W9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94B0606A31F;
	Sun, 27 Dec 2026 21:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lac651W9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 549B71F000D9;
	Sun, 27 Dec 2026 21:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798405390;
	bh=zq4FEEcrAjKmVi73l5JiCKNd7Sgg9rh9aVoWuzEPPgo=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=Lac651W99X9wfNTPt8Pf2PlF+wToOMo/dD9eNgNMhayuJGzJUubjEjHNca5neq6Tr
	 bcjNKn3rb9cCCyxJ8YV9XZOLGWzAYx0ugNJclM1qAFe4THQd5wGiWuxiGxS1fCPbql
	 2gm2bFfxwr+uPqfxJDRRaWfNJtVrmIDxuSBqNXMUT+x0PjPMDlK54qNYEF0b3/jJJY
	 kH1CAp7JLh6yaaVgUlvqXaWEzcH4PHB8A90KvJSsU7izXdSa4t0NgenV+iF5/Rs29c
	 3mflfOUbyuMa7rAc2ItZkVxAv/gPzc/ie4EP1grIvMlHrIbmTN66FKIz580Vu1oKxb
	 h0cNvQ5zZ43dQ==
To: Guo Shuai <guoshuai64@huawei.com>
Cc: <mkp@kernel.org>,  <hare@suse.de>,  <michael.christie@oracle.com>,
  <linux-scsi@vger.kernel.org>,  <target-devel@vger.kernel.org>,
  <chengzhihao1@huawei.com>,  <yangerkun@huawei.com>,
  <yi.zhang@huawei.com>
Subject: Re: [PATCH] scsi: target: Free per-CPU stats in the
 dynamic->explicit conversion path
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261209112334.526791-1-guoshuai64@huawei.com>
Message-ID: <yq1ik0ev3lp.fsf@mail.kernel.org>
References: <20261209112334.526791-1-guoshuai64@huawei.com>
Date: Sun, 27 Dec 2026 16:03:09 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Guo,

> Commit 9cf2317b795d ("scsi: target: Move I/O path stats to per CPU")
> moved the I/O path statistics out of struct se_dev_entry into a
> separately allocated per-CPU block, and introduced the
> target_free_dev_entry() RCU callback to release both the per-CPU stats
> and the entry itself. The regular teardown path,
> core_disable_device_list_for_node(), was converted to use this
> callback.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
