Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534471;
	b=afBS5huM7PcCI7VZAd0wGDiqPzHAbXM0wWyijvAiBMJ7DJhlwa9J4A/nAnOAktfMU8u8
	 qSXbHyYD50kBPAV6Q+56S2KpCNcLEoepXd7jIEKsG5Bwtg8CzbsUx2zTBElYpxJO1g/2U
	 7RxrqWUvikNtV9Z7DFx1TH0HYjhZvewB4/1T1HEe8kEBomhPTeCcOjif8xAkLkSQesup3
	 VPpqbn6d4CIgS0JrTmKdMxbAisXDsfJ1pCV1eXjZ0ceklE+1GKR347SyzZXpj2M6sJQ7b
	 v3ayWG4JePWsdQ1PodOpCys+bZwO+aaoUIGtO3H1ZQPzD8k3Uci+oyN3l1B82+UAjxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534471;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+0H+cSKD2at//I7On9scmMRwQRLZqKZ8CNvXe58dxLo=;
	b=WYvGMHrP5nDJf/3GpOaZDExWOBWC0i6+lQS6Nr5+NCIbTvQXF8RigCEETrfVL2cODtUo
	 O0M32JgC9Fbsu34twpjXZHHaFn3/kbF4VHHjrms9dIEVXzw0O0hgLYySKdnPU3ZU1YIPE
	 O7vb8TMp7g5OwNoCQlsgpXkA6FMI2DGN/SQsW0BK5HRqyJ8DAsVxEd+feHOYB71yAPlLF
	 +T5RgaOE6XwKi5qbAf1NThJbCwp513GD1ujaH3IvQbxYBxPtRzsLc4r2b4xuKDVWyFSFA
	 s34gcXpqi6+gHJhQ5rsbizJFtKFhEuyw0lR9LmfAF9tffTyj7Mtk7WuySBEieobDu2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwbfCkZe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D102E606A33B;
	Sun,  6 Dec 2026 05:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwbfCkZe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 947971F0093B;
	Sun,  6 Dec 2026 05:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534471;
	bh=+0H+cSKD2at//I7On9scmMRwQRLZqKZ8CNvXe58dxLo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LwbfCkZe4hZ2mCBjQMldMTRSeLeCMZlmRIj6CcEH7b0txdiKz10EOGww8NnPlHy/i
	 NejRSGW1Q4uLN3XWcdEqL9nSOvpfw8EZhLu+angpbSozQFpwsVDHv7nR0IsSstrNxi
	 TpNDZahaHA4WTVyUWvqjBJ892Js15bNjQzy0O+OgyHiCtf0KHQm2yBJ57viOgbr1QQ
	 1Bzf9/bCtidCp4tQkhzNZmRWhO6q4zUO6bguhd73tmriUGNYHKXFfwyD87yK7navfj
	 MPi2uxg8rA4DLlBJ7yIFNcUAOf8pz0PY27nHOcqVLJlZhNJttyiTWeB82wpCz4NOYf
	 hiQpY/IqFUACQ==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	Kars de Jong <jongk@linux-m68k.org>,
	Geert Uytterhoeven <geert@kernel.org>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-parisc@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	Geert Uytterhoeven <geert@linux-m68k.org>
Subject: Re: [PATCH] scsi: 53c700: Fix hostdata[] size on 64-bit
Date: Sun,  6 Dec 2026 00:21:04 -0500
Message-ID: <179598199049.702944.10830123964567670567.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <0df0fae8a75e46f2f1613d398c1e137211d924a0.1795423196.git.geert@linux-m68k.org>
References: <0df0fae8a75e46f2f1613d398c1e137211d924a0.1795423196.git.geert@linux-m68k.org>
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

On Mon, 23 Nov 2026 09:57:35 +0100, Geert Uytterhoeven wrote:

> NCR_700_detect() allocates four bytes for a single-entry hostdata array,
> to store the NCR_700_Host_Parameters pointer.  However, hostdata is an
> array of unsigned longs, thus storing a pointer or unsigned long causes
> a buffer overflow on 64-bit platforms.

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: 53c700: Fix hostdata[] size on 64-bit
      https://git.kernel.org/mkp/scsi/c/e9fbc0607917

-- 
Martin K. Petersen
