Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798409065;
	b=swTOsYg8FHxIx+Nk7DdNB44dKtaXDZd2cbHiCTXcdnA6Z9rI2IJGG6N8oNT9Vp/BGSjx
	 VjVuHh0R2zzVhxIdr/zITy5PEEygFbVlo5CZ/+W3r3kXH86BTojxlUV6NNr5eK6G/thAB
	 XBSWm+hNVuWK9+1S8chDra4Ua10NThlNbN/EWyL2Afjar7SJpur7ea8GfY0vx3bEjxy6s
	 X+tDr+G/7LVEvdH9LLscaSO4/1MLGenmExHSvSHgggyWhdxBEqWOFVv+SqrlL1dU284e1
	 cjnaZgDM1F4r02GVguj1ZyoeWH1J/NxYmwN9uocipKyJuUMSsUabJm2FkbPcvw94mDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409065;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=q/CF+ysW1XNhcj88mdxZ4G4EMKM0mROep60/fwX3bd4=;
	b=q1HSYjXH4YpMkGn9vvwrVjxKusbo/rk1XmQosDltg5dfSvuUlG4/vn2Rwl8wXe3FJUa4
	 7Rs3yTBwqoO2W1fJja5F2ArX3y7Z4uF8Ud8yYPEyIR+qyUoIhJuDJHLyW61kv0cGOEG7H
	 DjtKQuvrwNcrWbkkgnUKqehcINyFJlBAYjL3nxfN1CleT/9knRBVEHhuu73FHSwouqZcP
	 KM+Q/xjZvvl9gtDnryLh6rpBfEwcqvzP/YK/Rk4fJg8B9/IynE+oY85xd/Hwg4qWj11Ku
	 SlLYTrS/Uzo+Xm6rfdh9fyH8Z0s3xSRtqd/4trExhBhb1tz6Zo+EQrOTlW5WnfXtxwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZwqchkZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B55D606A31F;
	Sun, 27 Dec 2026 22:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZwqchkZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2239F1F000D9;
	Sun, 27 Dec 2026 22:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798409065;
	bh=q/CF+ysW1XNhcj88mdxZ4G4EMKM0mROep60/fwX3bd4=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=SZwqchkZamunBU+7X6ARhoEJv8vCsRYpNQrU8bYeyGNBz75uXZaAfwteQkQjTaW4+
	 GJv/w5xbu74Y4RaiUkPngXgwVNsH/i1teezy16z/nYQSwuNDW44MfetrlVUvhKiMsp
	 GWPRKJqsVB3BwDrF4C6NVrWwFir1ch02S5qRkg95xofvARKanUPGXu1ffcZ52fDlZa
	 FkACAfDQIYqqrEmYh6CS/NuDxoT5MIMigvB5HHTPS4fHNi8RdqbMZGYjvqX84tmKDe
	 1ld3/kIKtUZspnY0+AOpCmxdbDilcjR40xfISn6hFwaKKPEz99HxOqeNLgzpjJ4eL0
	 zgzGfcY/dwm3w==
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,  target-devel@vger.kernel.org,
  linux-scsi@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 7.5/scsi-staging] scsi: target: core: Fix the MODE SENSE
 long block descriptor length
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261213023413.86839-1-bugs@stellman-greene.com>
Message-ID: <yq1h5fytm7h.fsf@mail.kernel.org>
References: <20261213023413.86839-1-bugs@stellman-greene.com>
Date: Sun, 27 Dec 2026 17:04:24 -0500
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


Andrew,

> spc_modesense_long_blockdesc() writes a 20-byte header and block
> descriptor but returns 17. When LLBAA is set on a LUN with 2^32 or
> more blocks, MODE SENSE(10) overwrites the last three bytes of BLOCK
> LENGTH with the first mode page and reports a MODE DATA LENGTH that's
> three bytes too short. Return 20 instead of 17.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
