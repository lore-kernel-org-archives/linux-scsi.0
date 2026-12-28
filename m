Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426619;
	b=evCVVl7hgA/w3fzoCDdpLWT3VzeFDew05N6lgU03JQ9P/0zDbqgNm6eX6eus+Jx0KUkp
	 kN4/gz6nsxMRjfXxSTPhSOZLj6wu7xyIfgvD+2mYApBNi5GrY+6fJeO526ZZ/fdMLaj5a
	 GfunLmTHufcAKCsTWUo/+/Sb8Qu1URjwMxRivdMvsvAVmHDoTRcUnMsbFEdGW9ce6faYN
	 gdAY8qn/ndbxM6Vy10hUKqOtLXTMu280Lkoa9NPKdRvvYDnp90nWOuymb6ByHARKYaiLi
	 4XlpRnCsK7YA0REHcPcNukndb08wjyU+/ZfY0NsFnESBcZRJk17UUree7/FHV2wmwKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426619;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PsDcEDc/WL7mr00awIRKhcXyDpqwQnmfzGZjXX9qp/o=;
	b=E5dEgJxYkIFExmJR9qD3g/Z6iJgnnHrCuJeAtbRsSr8v+uQuLOhbZ+551p0Qe4mXFG27
	 7lxlb4jfb9qmTN5IUfwHfpEeE+Ibqcpr7y8eaM9Xje7HaiXbNg2mYfRP69cr/9xQseDsF
	 imCPjuApBGfumqHZJ2dxgqu0qU5JOvM4JO+49aIPwXJcQu3IO4Z1Q/4/GQ0dBTtI2bckL
	 RFbPO1naEE4yDSgJNihGX+0GVyPw01XVEp+zIFo4TqTl5bYxsXmh462JSHyvg+sV3HTq/
	 8buRIQ+X9xoyIJESW3IpIkrYdHnK+k2RbEJBTzBoYTahGCd8TQjW/aZy8Yww1o2jOMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ck76ksqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4536606A685;
	Mon, 28 Dec 2026 02:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ck76ksqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CE9A1F000DA;
	Mon, 28 Dec 2026 02:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426619;
	bh=PsDcEDc/WL7mr00awIRKhcXyDpqwQnmfzGZjXX9qp/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ck76ksqILSvhA9qxFk0Uy5Yz0V7AsQlW1/hYZ85OtX/9bw1PLzOp3hTuUSi/NNmWB
	 bsz8Q668sZj0co48o0dQb9QWoGvRHpa5nj+aTUA14Z52k86bWt2+kwjSTGX2Qkh3Yj
	 1O7A6qJDrfbxMCw250y7kjRJp/+JCN30zbBJlDcRlvW5yYHFH77+Bh7/yFLQkFSnMT
	 Lq8qez/iFJ6/CZsfxwHTCMUasxpe4PDBpP3uKrNef/0nujkvgGvU9qOYXeVOPzwm/B
	 GZ8/5lb0LZiVvC4lrdJXSW9mnrc7ROiSCqwRB2W+dus2id3y6q/A6SkQ0HTx370ApM
	 7kEaSaOjJ8/QQ==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Hannes Reinecke <hare@suse.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Alex Guo <alexguo1023@gmail.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: aic79xx: Free critical_sections in ahd_free()
Date: Sun, 27 Dec 2026 21:56:36 -0500
Message-ID: <179788642749.1776527.14541707150396230312.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179665825342.1185873.10052911793548071294@gmail.com>
References: <179665825342.1185873.10052911793548071294@gmail.com>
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

On Mon, 07 Dec 2026 15:44:13 +0000, Alex Guo wrote:

> ahd_loadseq() duplicates the critical section table into
> ahd->critical_sections with kmemdup() whenever the sequencer program has
> critical sections. ahd_free(), the teardown routine, frees the name, the
> SEEPROM config, the saved stack and the softc itself, but never
> ahd->critical_sections. The only pointer to the buffer is lost with the
> softc.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: aic79xx: Free critical_sections in ahd_free()
      https://git.kernel.org/mkp/scsi/c/13d264bebec3

-- 
Martin K. Petersen
