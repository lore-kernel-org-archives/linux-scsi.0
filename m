Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029559;
	b=YiRyWsfDfjbYKd5xPxgpGwsEYrAmy7gqVWlzcUAYq+Yojoci25wGa5nFifBgYMd47zOj
	 ZDrVKxUF0q4WSuBCr9GHlFDeh4ZfkUTZ9+KUvbe1XJuS8db+wMZFHYWqtOgnmj8iw4DDd
	 VSI/Kh8JEBOwUqEi634kYFRqcGp7wztH31rs/yyq1Bao+l3eOtAzLTxKyHbu/AzDrIXPD
	 ut5cdIsCoB42XLRepbg3xW98+sfUubTwrfLkjUog7dSwxd0nNd+Ecy9H4+sY8k59B8aVv
	 fr2peGjBxjbvihaIFXoZYcbaTrRe2Po6uae9zDupdHTKm4Le2ByMZU/n3F1SKD0JFoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029559;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5M1r2NFr9k15qumKv0yjSP/WpyviHlq7FlnhX87a1Ls=;
	b=rA11ZZHj+MkcgZM5PHMCHYCaKXjylKhfHjT4k/pcvfWPYYTpOgfmIgasdpvLUwSgE18m
	 WdZodFAgSPvywB2XLuCgPMgXmVGIFw3bU5ugXSNGrg9Xip9P/fgbiOb+2v+1GHJEpsMvq
	 MBFBW8HdzHOphrIUi5wu0oJ3H3XarEcsUUnDzFN8y88rridXL0220f/+qsvf7/pigaDCj
	 /SXGNTKKlYXgmhai9xJjAqD+P3rhZvOKmPhgUQw6tNQ7/6j9pdL5IXEXHQNoBvjev/WTN
	 VIWEj1/mi7pEWC0ZtfYgEyrKpUekx5l6TZG1PgyB55A2mRP5QmgE37/DSpn5Jiny/ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUCv5dXe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AE7606A686;
	Wed, 23 Dec 2026 12:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUCv5dXe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79E4A1F00AF6;
	Wed, 23 Dec 2026 12:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029559;
	bh=5M1r2NFr9k15qumKv0yjSP/WpyviHlq7FlnhX87a1Ls=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mUCv5dXejCLbXxMjdsODizkREhTddMB97swlimYX9J9v2+QDr89EtedyvaiX+f2hO
	 ZMAPixUT5XKW3vktpJooqjBJXjQAlA1uL8wyhUH9B8ZepUvd1GGcXksZ7GYJ4Rf7fM
	 53qI+iIkfBDBI9K69ngERR5ZDPgRyqEpcGmY1XxPrUySqdMWwVBEZvO1hyFbulQyWI
	 Wy/s0rogyd80GsfBlqP/4cbt9kvzL1x7FRhPl9LgMtKrdsiRlKYAVnmeeCTCYxlxgF
	 qGkWkKjZ6tzizoZkcLK4ZbGL5sAjUPK6TtHBl0ofrqiTwRP/GTek8ET2e/0MgLqNdA
	 pPHN6TdImONBQ==
From: Sasha Levin <sashal@kernel.org>
To: Dmitry Bogdanov <d.bogdanov@yadro.com>
Cc: sashiko-reviews@lists.linux.dev,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] scsi: Revert "scsi: target: iscsi: Fix hang for aborted WRITE_PENDING commands"
Date: Wed, 23 Dec 2026 07:39:17 -0500
Message-ID: <20261223123917.1591974-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222164951.GB19520@yadro.com>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-121-sashal@kernel.org> <sashiko-outbox-282176@kernel.org> <20261222164951.GB19520@yadro.com>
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

On Tue, Dec 22, 2026 at 07:49:51PM +0300, Dmitry Bogdanov wrote:
>Completely agree. That revert has no sense without my second patch from
>my series. Precesely the second my patch is a subject to inlcude to stable
>branches, the first(revert) patch is only for the branches where it 
>(d5869dae5080) already exists.

I've added the second patch next to the revert in all the trees, thanks.

-- 
Thanks,
Sasha
