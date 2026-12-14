Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236258;
	b=CupBX4JuAwhD/bRyesn8ZX8t5xiQJeM3ZQFnl4VA83kDMShm+nMG4sUs4GFMFy2PSW6r
	 CtTlV4HoZbiLGH86FuczWs4PiE8965aIqCnaR2aL0wIAYU8SJazHMaB/gkQHUsftljVdk
	 DB4MBPTr3M9iEurrdW5IibegMyPS1B1e4H9ON7+Csz45GFfqKetn0azTr2+74Zsqtfood
	 YzZwI32s4xlcZ0b4LOpE+2c1daDsv3O6HBJ4/6avMXNy0Cm6HuJkqaxug5AHvY4iGgod4
	 cVqp+HOj0gJBB5zTDCgQgh9ahUnISPUDFsGHq4HmMiBv6nNzSsL8YLKsmLM4a8BB0Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DrdAGJ9tjdOpjNxIiARzk0Mr/FsfVNc8fEPUZyXAqxg=;
	b=q3sEPMNpwUtrSxMf5hxqB5XpbcJWk2/3PudiSjqZ3e111+4eaK6vggXYY0Tl/7NFqyrA
	 v4dhffns2mxu6awewCe6my7G5rT9P177NfmH71sqtRacZadT7NqNOovMYzjZnhm7wpMCv
	 qkobMmFsZMqLyJoRm4uB0JCTtaEp5R0vDqeSKNmDoYSSMyR4UAbBIOd/vrUr0fLTfSSTr
	 YBJDS43BIrWy5R1GzStnGu54U/KGV4tceV4I5AEHt6HCi0qCu+uFBkSa/bK+ZEXcdsAk1
	 OuxIPhJ85h4xCDrNdhFRVAUCMt74HUTGaklhNn7XMRkc87F9Ks2F1A4UJ8xYg0tHaNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGemTWnI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B998606A682
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 08:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGemTWnI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85D831F00936;
	Mon, 14 Dec 2026 08:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236257;
	bh=DrdAGJ9tjdOpjNxIiARzk0Mr/FsfVNc8fEPUZyXAqxg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kGemTWnIqzfCsZ2RzVA4mPebpj8dqfq5zgL9uZ1g6DFxnqwgnu7qWN9QruwXe4F0G
	 y2P+3khxy1iGskEcReNiioAK0KRD5QkZPnkNNwvdnREajEbI1ooipRSPGAsX585fm3
	 AFVWAAzTNXaTy6qMAezctD5sZ78bz3SnlgsA8p7HtG8SyaA087Ov8bG8FOzuKoQEM4
	 ElI7GE99UwYhgqGy1wFkAMEFaWqT6YBAQzMIaMRE5gpFTeU2YeDS5Qvo6aREbNvhZh
	 5CYxnyorXVT3/8YbzX20OjXeu0dZ+TtlCP+X2/edHEnBvjX0xpbckvPolYuNpjWyrX
	 9YEhp1BVejbRQ==
Message-ID: <sashiko-outbox-268076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: sd: validate mode data before MODE SELECT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiacheng Xu" <jiacheng.98@bytedance.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261214080807.1646-1-jiacheng.98@bytedance.com>
References: <20261214080807.1646-1-jiacheng.98@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:17:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: sd: missing Fixes trailer for cache_type_store() bug fix
--

commit 69c1c662eb7faed8aa57872f8df165bf3875bd2c
Author: Jiacheng Xu <jiacheng.98@bytedance.com>

> scsi: sd: validate mode data before MODE SELECT
>
> cache_type_store() uses a 64-byte stack buffer for MODE SENSE data. It
> limits the MODE SELECT payload length to the buffer size, but calculates
> the payload pointer independently from the mode header and block
> descriptor lengths.
>
> A malformed MODE SENSE(6) response with a length of 68 bytes, a
> four-byte header, and no block descriptor makes the current code pass
> 64 bytes from buffer + 4 to scsi_mode_select(). This reads four bytes
> past the end of the stack buffer.
>
> Bound the reported mode-data length by the size of the local buffer, and
> validate the header and block descriptor lengths against the remaining
> space before calculating the payload pointer. Reject responses that do
> not contain the cache mode-page fields instead of reading beyond the
> buffer.
>
> Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>

[Severity: Low]
This fixes a stack out-of-bounds read/write in cache_type_store() that dates
back to the original sysfs cache_type implementation.  Should this include:

  Fixes: 6bdaa1f17dd3 ("[SCSI] allow displaying and setting of cache type v=
ia sysfs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214080807.1646=
-1-jiacheng.98@bytedance.com?part=3D1
