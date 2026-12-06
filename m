Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534370;
	b=Flu9NVT/ZkwXrytlO/Q+DLO4GdpY/I+iBM+CTfRjv+xL1yiJ+Na0loPaH6Zgep2LjET7
	 hrGdr7EWmjjoZzH5YQfYcO5W/hfb80P4PtwJDcCshxukSW3lcdWSY8okqHZ0dZJrv1J2k
	 /SIhAgmrbmUC0VR3Z5UE1T739bcG67cefFgk8uygcMKI2SDBZaIoPhMUIq6sJxnY0EbHD
	 LT/yDWUttLX504kHu20Mj0k7K/RxvWDD2RYr9zDwyz1gPsonJ4W2BVicd7KsQpxSrH/WY
	 vUw3mQ2NaAC+px56UTAoh7CnQoIsBXVUy2n1Ej6eBhhd0cPeP6nXhj35N2ovCj1XRZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aVMfnWMPQyvv4pS/7T5bkWdDgDNa3xFxz9zMoORxDxE=;
	b=j+YGnj2Hd/6/+XaZprL6w8TdJdUtUq1cldJ1JeB/JKVpNosxYBHJBcbvYiSa9R2uxRYD
	 odkEq0IBOCT4eHcSm8+1vo/yVo5W6l0BrjOMwOG5H5GsvpSyyHfe3qyHfEyeuyOKFRt+N
	 0xn45LOXBvuZuTk2fW2mExoZvjLHgbkaDyP78jaaTy5iBQnAYDGWJbWpgpsM/0CHA9irw
	 6b7GHGMrRCNXUgI/RRMRI75btxBlP2tbHD8zWwhvJMQ5dxc6tpmgZ0NLZMYP0ljckR4bQ
	 qqDNBhw0GoO7AhwgQuXGRf0kkzw8bbKljSjzVvhWZZd3XX+oIQEQnf2ZcpkUi8uY+Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqqi3HQZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA143606A31F;
	Sun,  6 Dec 2026 05:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqqi3HQZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ED171F0093B;
	Sun,  6 Dec 2026 05:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534370;
	bh=aVMfnWMPQyvv4pS/7T5bkWdDgDNa3xFxz9zMoORxDxE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aqqi3HQZHN0dHEWyCi5i/sBM2kbkBmYy1aC7wXfl0LpV3B7FVLxPocXro/cZBO7T4
	 Ba7di/KJp+9IKv9r9n0MB64KkKSNfdlp9iAk3CrKU12CJtKKSzXtdruBBJEeRuxhVI
	 nSWV4ZpEBqIGbanQmipD+I8bg9cemUzR2DcQk1aQCh0ytyqHtSAr8eGmT7LuVZB2Fn
	 JWD9Q28waoSJGkfZ/XwE1RgniUzqUCGq7NsGOF/wrnLk4RkSos8/vwakkKW6imdTQB
	 Q5G9xAFX4DNQG/wPv5eqgaTJYpYQTbHE5yQlBqEee5ltzK/7sSkX5yiW24/hY4MrM5
	 /x7J9S3jO6m2A==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: James.Bottomley@HansenPartnership.com,
	John Garry <john.garry@linux.dev>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	bvanassche@acm.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] scsi: core: Clear cmd->flags for terminal queuing error
Date: Sun,  6 Dec 2026 00:19:20 -0500
Message-ID: <179653416728.1235537.17084384023878497575.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130075402.113855-1-john.garry@linux.dev>
References: <20261130075402.113855-1-john.garry@linux.dev>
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

On Mon, 30 Nov 2026 07:54:02 +0000, John Garry wrote:

> If a request can't be queued in scsi_queue_rq(), then we error out with
> a blk_status_t code. Such a scenario may be the scsi_device has its
> transport offline.
> 
> For BLK_STS_RESOURCE or BLK_STS_DEV_RESOURCE, the request may be requeued
> in the block layer. For other errors, the block layer ends the request and
> so we won't see it again (until recycled).
> 
> [...]

Applied to 7.4/scsi-fixes, thanks!

[1/1] scsi: core: Clear cmd->flags for terminal queuing error
      https://git.kernel.org/mkp/scsi/c/ef6c90a59d5c

-- 
Martin K. Petersen
