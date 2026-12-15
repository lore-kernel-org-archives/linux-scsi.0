Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308060;
	b=SYOQYIkQvjizhWfAZGo9/jaSekhV7IeILHbZTlL0Z5GjPwsnguCkREpM67scJnjdl7/l
	 5g1xgqgU/HJlBLPI84xW3sE/KnzvHzMZThonnRCyo1mGThz5QZuPQryGiySTFNUW/vpId
	 QxlZ5k/YkXS1kSXY2xuhkpwbK3f+icv3ioKQPNx/OjGKQ/hTvBuYV6fyZaVSUItzC7enq
	 To70gFLPhiSeX93z+WvjkrH552HB4a9h8AiuptwtCYzToMmAeyOptSSqK1jIk4i/YepdK
	 B+cKTUjkz+S3zZiCYYnuZKrYfzkRsyYS1xNtGEGDcE/4HkUGr289mYBjMYi00DX6IZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308060;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4I3adZOY1TlGugr7glLfIysfz54Y4QhTp8Ytd5dgaY0=;
	b=jvQBlOC4rKssUP3nErSPU/rkYR27B8WorwIpSw46cYjqoCikXOq6WWBlMBKHWsvt5Yjq
	 shKC1R+ZWbcVam4XY2mZNIA2UDuPbX14UdqgVy0UqsPLZPl+ok13KfDMhY4tmy6FF8jL7
	 Vgvq/39Yw298lzv6nuHfgK01PnMI5ITb3Oof1gLL0dmfSXYgsclqpmECzK19TeqEP1MFL
	 I83u2yf9RfH9NZibkYi4C+OyLhy1Ufs8spA8zTEZNWSBxetvDzGgjW0TPeNT6J9G11MUL
	 OPLetsfZrW0zWITJ3jUiJ6fFzKwDm0u+VjodNpquCU8K4XbEXmXemjPdWjvsVm06AfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfjQAP43;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F2A606A33D;
	Tue, 15 Dec 2026 04:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfjQAP43
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2CD1F01564;
	Tue, 15 Dec 2026 04:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308060;
	bh=4I3adZOY1TlGugr7glLfIysfz54Y4QhTp8Ytd5dgaY0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OfjQAP43UMtYSiNSprRvdSfHHCER+AUWpZFVOJZtVLGbG/C1lVZCBM+CTGoVJ+ZCP
	 5z2suVgBUpraYEcLSRGd4IfARlN6uDDet+h8HORs3E1PsLwfUV3PjHvLNvGnxdH37S
	 SQe7ehUb7LbTcyCVmw8ElmAzqVGW+xc6AGeth/CKR+Aylpyr9hp3Ru2EBy4nZrhfuW
	 8/r40rBJAtvtfC5IW++qhMZesY60wo6mlizG12H7Z652wCz9iiRDyyl6tZluUe84Ea
	 83ktEbTmlykPvO9csGW5ZapOxejUxDAYwzJvy/A/14tfx2jzlnZU0Vo0sBqRdL07Qu
	 ConwHdco8iMhA==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	shao.mingyin@zte.com.cn
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	James.Bottomley@HansenPartnership.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] target: fix error propagation and logging
Date: Mon, 14 Dec 2026 23:13:58 -0500
Message-ID: <179730176526.1442515.13624113727263874833.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261109113753774uzCxndU_9x6G5W63TB1hA@zte.com.cn>
References: <20261109113753774uzCxndU_9x6G5W63TB1hA@zte.com.cn>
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
Content-Transfer-Encoding: 8bit

On Mon, 09 Nov 2026 11:37:53 +0800, shao.mingyin@zte.com.cn wrote:

> This series fixes error propagation and logging in the target core.
> All three patches are independent and can be applied on their own or
> as any subset.
> 
> Patch 1 preserves the error returned by the fabric make_np callback instead
> of replacing every failure with -EINVAL.  This one is a functional change,
> so it carries a Fixes tag.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/3] target: configfs: preserve the error from fabric_make_np()
      https://git.kernel.org/mkp/scsi/c/219eb1b6e204
[2/3] target: tmr: print ref_task_tag as unsigned
      https://git.kernel.org/mkp/scsi/c/72a3cf7801bf
[3/3] target: tmr: fix the inverted drain log message
      https://git.kernel.org/mkp/scsi/c/60a37fefc2cf

-- 
Martin K. Petersen
