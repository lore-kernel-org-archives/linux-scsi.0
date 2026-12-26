Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798258391;
	b=VNzDlE+AIyq0LUuJbezhRcs1ppZumbXQkXCcyE0+1khDLI0o2FdHhxiMndHC2DUVCiAc
	 d8QCmLugOHpraAfnWYPMvMgCJXaH+d9IIijsPktA5LNdWdyC0HMg1zbRliEsfcWltRjX0
	 wlndLw2+ZdCMvaS2fcmF7tLwHkJUsRoJp+uMFdVqLctUS3hV88SHlKkZyWElxsd577Orw
	 /TkJCp8qti63Px5wah0MrHTL84dPogrJNa7tF3JnND57exEpkjMO10oIiDgkhMeD/EH8h
	 jHar+nwaNf0pBAuuLVxrRou/hZj1G/pHWy/LvhT3+/T0VI9vFlw+0uk3rQ2+fGmVeww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798258391;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/+9whtUaojieKwdnym+f1GcIwW5ZU2xOvB/pLmVFuF8=;
	b=j8oyTvYMoA8Tjk3ReGIWywCQy3gqCM7/lniNPVRScGIwCVY1BMhmTyPUvH8mjT7xFvNI
	 01IIP8pf3OUsBHazpTHz4gucy0K4H0epaKVGF8TrbmaG+h1OP/4fo0beTW4BVkkz/EzsP
	 GSv3heGY3VDV3vEzKJs46dnUG+LsVbCilUuCyhp4XdbOjUsPb21TfYzl1GTmzNa4aTmqp
	 z9VEmHYgaxHZkPiwO0+uJzRkin7bcuoWMi37q3fXw6tY4ZN9z0zXumTlBhpm1VKirYOuc
	 9tiv7d7H0/DNJQtDq7J+Y9jakvyMXZV+V/IkW1zBBvkCwox97AsL9ickziTfw5lQ3MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1zYcgij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D407606A31A;
	Sat, 26 Dec 2026 04:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1zYcgij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2E111F000D9;
	Sat, 26 Dec 2026 04:13:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798258391;
	bh=/+9whtUaojieKwdnym+f1GcIwW5ZU2xOvB/pLmVFuF8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=o1zYcgij1dZ6vCE4qjAUs4941tF1uqp/+PUh3A07Xn9FwZw6mTe5tuX+IMbxe3Pk0
	 sDcfr7Z+3gaUh2A/atIxlHCUh3R7x41TJnl7MDTiJYm4NCB5AQioP0mgPrFkd0GzzL
	 e7WanYX3+2WTkqWEU09QO36zBb3mYbVuqHoqWIjhZBErUOrjyNtKWbpmWuVBPXfOGw
	 whBwy37oHYBveUNiQdEA1J/ytjoILRduZdvlCrsHmejCCb8ItSKZWofsqMsyc2e38m
	 ioCR7XdI4Up9BU7k3/+jAX8HujZbFzWjNWXH76tpt8dMER3pem/ee+mtdty+qhtiKt
	 J8Ocoqq5MOZGQ==
Message-ID: <9093750e-5bf6-470a-a1c3-0bb81d2e11a4@kernel.org>
Date: Sat, 26 Dec 2026 13:13:08 +0900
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
Subject: Re: [PATCH] scsi: leapraid: don't warn on a task management request
 from user space
To: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>,
 Dongdong Hao <doubled@leap-io-kernel.com>
Cc: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K . Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@kernel.org>,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224152947.580581-1-hmjm081106@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261224152947.580581-1-hmjm081106@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/25/26 00:29, Hezekiah Mogere Joseph Mayaka wrote:
> The func field of the request is copied from user space by the ioctl
> handler, so WARN_ON() here can be triggered by any caller that is able
> to open the device. A WARN_ON() is meant for kernel bugs, not for bad
> input, and it panics the machine when panic_on_warn is set.
> 
> Drop the WARN_ON() and keep rejecting the request with -EINVAL.
> 
> Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
> Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
