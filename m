Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426626;
	b=hcMEe+icRs+8i/S7B19HUnH60mH3Gd1iWpl83L3NiS4F7eNN1t/SrWMNPkysID4rWcX9
	 i1uN6Y0OC7mrthSPHXADIOVNo+NkBT/jKdHqhhwH/OB6hw0k+yf7dPazNqeJYiGPSjaYA
	 eiuFIl5Xo32KYxFektsmUUahJAEc9VPHRFd5M5WTapSdMLwFqKsbJgb6PY9W99RYnmdRP
	 LYQb7pfQmLAEV9a3CXkqK3JorvZReB5fDGPpdyqNrR2bxIZFsPs6cXCWa50KwkOQUfI+T
	 N1iYU4rhEUxjVQxzIkW1Hws9lwKhTiWtCEY1c3/iTRCcVxv4DkIUw105TfkjmxrP7uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426626;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3XJ8i405bRQJvKmOYkHyxUzF7V/E9uz1U+Sm0lwktsk=;
	b=YoOz6Cfy57eZsU9N8THD6S1q9OIlFlBlN4JJinAkrtysW1A5kgR8qheq2mugP/gyJHad
	 7Y1BDMtzSFtzWjskcztaxUY0eODAG0X84amT1jEKhZvV/M9jtr4VfZR4Y3zkthBXbx3OH
	 i338dIcMVqNVANFxWhkmKcgqcUaMCH5TBqR+uygWpK+p2LSWcTqmYfKXT+RG8ngDuAfqz
	 Z2qTkaEhDWfAb8qHiGNcQsL6WBwEn8WNGJ7Q0vDeU3llT3olMYKNx4pm/cozTpReiSXsA
	 zNOsZv1yRm8gPQnafmRoWmiXBPeJND/8EX0qEiv2+0B8W61+Kv6LdeymXbcIhv0qEJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjQlLmjf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF72960A2603;
	Mon, 28 Dec 2026 02:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjQlLmjf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 700CD1F000E4;
	Mon, 28 Dec 2026 02:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426626;
	bh=3XJ8i405bRQJvKmOYkHyxUzF7V/E9uz1U+Sm0lwktsk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kjQlLmjfc2tppavNYauONkDN5M7O28a16vbi/t4Z2QgUCnRd1+SviKsA/TAsjozUv
	 VQnAJlKZN6bysFUEJIFKOwNgplEhLAcFKGW4p9Zxkep57Efn+r1J9aYOofzIcLdoNi
	 74nqLJdhWJ/9DitgtJjGlK/ZoRGxHpt4EYofx/FfW2esJ7rgCaBFficec4EHhcQ0XQ
	 MWxcBRizx0KlpzaqRSNaXyxOyxEKRQwG3Tl7yvK/eriWNyOfgtpLbqceeVGIZ8vTXX
	 nzaWvcBgKqTHQ0NzFWRGWWBHxKVLHSbQztUDnREjmgHUPR5WNscs+Eoz0b7+mjaqnv
	 y78EwnJ3jI72Q==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	Kashyap Desai <kashyap.desai@broadcom.com>,
	Sumit Saxena <sumit.saxena@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Ian Rogers <irogers@google.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Laurence Oberman <loberman@redhat.com>,
	mpi3mr-linuxdrv.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH v2 0/3] scsi: mpi3mr: Fix error return, start_time, and timeout check in mpi3mr_bring_ioc_ready()
Date: Sun, 27 Dec 2026 21:56:42 -0500
Message-ID: <179788642761.1776527.12810482349897145502.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261120190031.1587531-1-irogers@google.com>
References: <20261120190031.1587531-1-irogers@google.com>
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

On Fri, 20 Nov 2026 11:00:28 -0800, Ian Rogers wrote:

> Split the mpi3mr_bring_ioc_ready() error-handling and retry fixes into
> three independent patches with individual Fixes: tags as requested by
> Laurence Oberman:
> 
> 1. Return -1 instead of 0 on failure exits in mpi3mr_bring_ioc_ready()
>    when retval is 0 (such as unrecoverable controller faults, hot-unplug
>    during reset/diag-save waits, or ready-state faults and timeouts
>    after mpi3mr_setup_admin_qpair() sets retval = 0).
> 2. Initialize start_time = jiffies on entry and guard the post-enable
>    timestamp reset with a boolean flag so pre-enable failures and
>    subsequent retries never read an uninitialized start_time.
> 3. Rewrite 'elapsed_time_sec < (mrioc->ready_timeout - 60)' as
>    'elapsed_time_sec + 60 < mrioc->ready_timeout' to avoid 32-bit
>    unsigned underflow if a controller reports ready_timeout < 60.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/3] scsi: mpi3mr: Return error on all failure exits in mpi3mr_bring_ioc_ready()
      https://git.kernel.org/mkp/scsi/c/d0a062885c2b
[2/3] scsi: mpi3mr: Initialize start_time on all paths in mpi3mr_bring_ioc_ready()
      https://git.kernel.org/mkp/scsi/c/d4e537a6a22c
[3/3] scsi: mpi3mr: Avoid ready_timeout underflow in mpi3mr_bring_ioc_ready()
      https://git.kernel.org/mkp/scsi/c/393856ff49b6

-- 
Martin K. Petersen
