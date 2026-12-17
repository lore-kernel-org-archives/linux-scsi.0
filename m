Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510700;
	b=Dx+xD8kSnA1cHM6vyRqBwCy8cd16AoL9l49uyxjzaZUES33eW9VL2beZ8alMuWSXPops
	 dg2lo25nbRpDnCWmz0x1mCRVwOfnLpkun8cFvavWEZE4wA/EXmb5aIdbeKF2DssvH+m6L
	 aPCfexEpQhI2nwY0d9KTz08pHrjBHNVDBi/T9HCxV7sM9p8qC+5pF/EmJBAgOqDT9co6E
	 /rE5WJ4PtcOX1St14hF2I3QJK/T1WTqy5JASt9OhUy0La2Z170e1/QT47m6nDxqc4PW9L
	 fgtX2aczOaDqxKRPGLVJosPHlq9xFOtERR43GlhHrFRV4hbHDuTyAHz5T1WvLcj4TAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3/PimLWZfeCZPlHavYyeoJ37UbCo0qyn2elrP6qzU7Q=;
	b=uMRwGEII92Snkw1YZuR4oeCwi3Vv8VW7Un5r0lLbOQ5UhHlwVB54BbbHP4h/qG74LTyG
	 AB6FsfO/ag5N7en/Cs495GdwKfLeqfyTSx2fbIQP345b/OoLsesSEDWeKUF2pgYugi0Bz
	 jzI6W25+0ZTkiBj+m91UWZfw5EexyTzrxaGB4hGjRyEmjt74404kGgwKDoltVswOugZjO
	 owzmKcs/pDOTPcQZvp120w9EJrUiaiZuL0wTCXWIN+sSaiPsZ4A8sQ2xAJYvvS2CzF+NM
	 cBrnkXqw2HBgk3I1QPD9uw5ircAaRXgJxG+R40D5PvPlIhhvUYExUfetMif3IDWq19Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L5aFB6ZU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE993606A33B
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 12:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE993606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L5aFB6ZU
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so11031a12.1
        for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 04:31:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797510698; cv=none;
        d=google.com; s=arc-20260327;
        b=sz+9pITqWZYY3+5ngvGUf3TJe4pfC7TNK+U5qFjMsDnNXUF5Fn0kcKgpq8xouNgI16
         e9ZkfFS0SNPmZRISVBr3JuXbUMm4ed9wX7zvvK8oPy5tNTG0dXLR9o2blG3vgbi1N9x3
         6jn0bVZTBGQFb1RimDljkSIlOQqVwWvSrRNMqkQOzFhSMJG3cofvj6CyDeBbCGndpUnD
         LIov1VFyThJ8/ApAlW5DJCF2eiv2EieHOYsjHPtMrb4nicLTOEQfyoYs4LKK/L+NB8sB
         KfbnTvIzgRt5g1iZAjHmrwfVKZQGs+qX54gF2A29S78l8+fIdBV6A7fK9qCdDy0/Lw9G
         68Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3/PimLWZfeCZPlHavYyeoJ37UbCo0qyn2elrP6qzU7Q=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=qb1KFYg5L8/qKNHiomRbwIwKy3H7PT/SeO9KtzX16FGg8nBpo9Ij2LhXeiMRBp6L4f
         MYPy5aTNbeTGeZfaZbf+M5OqvahB81jpktbPEjT4tO4SVTsOr4fKArCdg0/Trrvv1I1P
         Vi5nsYGCKe+oMMQaMCkLExm0soQPf/TvX2aEl7zoZ8BHh+HmJCRK4kl3vZCMZvRo/NcQ
         IR1GzGH1iWf3pYV57zMnnxllolkY7qC4ojlu1K6H2mZsBUUUhqtZ/oOs5SjQtEWXy2Lh
         F+UTSFLJKFNlR5n4h7O5mQ14yDwFtSlv3atxJKMXto0Z192Jui+NM0q6xvYDMHNmhBl8
         S9Pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797510698; x=1798115498; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/PimLWZfeCZPlHavYyeoJ37UbCo0qyn2elrP6qzU7Q=;
        b=L5aFB6ZUbwWerBthg7OM2gh4ZBaRimoOZTGgkBgPe4O/55qWSMeMtptx8pIi88heAn
         del3gqd3rmwsyp2SIy6+OJ9PAuwHy6DMwSptpH+MIYXV+N2piDnsZ4t5kwU8LYBrmLje
         EBB1RcmB1GC4VWJec1xBd4z+c77Z4X1x4PBNidfQ+3N8Zp24nsY9TrbEYRRfRhSklAZJ
         DLY8jQPTaUnIppkiEE8XNky/YlPfAE7LODepI6wQtveZms0JO87DKF187THCZmO4ueHS
         P9lOzbKZ7o8nKdboS9Kkqu18gqTTl8iqtwb9AU/tdWzWk1mZuw2KpamGROLhorvvLCqI
         gRtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510698; x=1798115498;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3/PimLWZfeCZPlHavYyeoJ37UbCo0qyn2elrP6qzU7Q=;
        b=qS1hqFfIPMZ4mg60D/pQTnrMdTGSmR3ZcLPXB03y534kR/p4xQ1MwltqwSQv0Hfwe3
         8QbMte5rPZDZ5CiVmMstMl+MjgF2ap6s/V7zcsqVdUR2n6IhAyXlA1mcaP3X4fQ/o93z
         DnMMm0U8swmBW7VwhruZA3Dtp9z0HrBuWKZpZqoLG0rNcPwufqTcOch6VPz70NAtOOnR
         wDLv7O8XXLAz7NoHpWjECpW6OCv/ew0zBOJ5P8llCCdn6fbV2nTttg0yhATwNQ651Jix
         nTOhgNyQb/OSFnVUJCp/nuFyyvDaSj0hxV2GKfsHY1kuJcHGDSNHDpDX8lexYgV4+MIm
         QzOw==
X-Gm-Message-State: AB4q+uEpZBqKW7Utcv7D/2xuNmCUWvt1l0HHwM+YgPhuNvCxyqfDHsSi
	0s3odTqci+TWqQ7GLmkwYnfo3B3dP/YaH+c/8eD++9dJRhd8ZrBNsKmTrG79fVJnVOgLOkZiVBz
	7huzkvZw0DGdeAD8JRKAYnBfBUHxBaL4Tk7FGTXeeC87B0BxYKaxr3aV5
X-Gm-Gg: AZFdTZdRUUijOzMwFJEwLAp/e1MnWGlVLhjR7VCB6mwqy3YI7wYbCy3M8NJvt6N/j1w
	k6FZiJ8kokvApLUIMhWguswrPeIwNTBBo8ri1ihLMAHJLL9uv0lPh4OZEt7FXegdIWiei7ByKxB
	heP4j/BdLGGV6FGsIWmgD5FizsrM1+A8awItOmpV3mNfzPMeVc0GVPxHUaXN12GV67zswmrSH1I
	gVWHk0HdHrk4kKfSuBMLpfd9RzI17eG6OIFMj1C3lSVpBaO7phMuC2iz8uf6UVH/uMYIXnWTiri
	ipEgaP9iSYp5j6WhfPCpNXsSeye8cKkobMGvGTKof2RNXH80+4X6HMwKZ8H5P+1QVamYOknckRg
	Bqu3Q8H2VEmefDYu/iHne4Te5jcPOs32eSO5GIZFXSdqD1MNo06Qjrpst1Q==
X-Received: by 2002:a05:6402:916:b0:6bd:37e2:d0fa with SMTP id
 4fb4d7f45d1cf-6cae557b9c7mr63954a12.31.1797510697845; Thu, 17 Dec 2026
 04:31:37 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797408126.git.powenkao@google.com> <628677859a671cde550a479fdad27e8a99df5801.1797408126.git.powenkao@google.com>
 <sashiko-outbox-274852@kernel.org>
In-Reply-To: <sashiko-outbox-274852@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Thu, 17 Dec 2026 20:31:25 +0800
X-Gm-Features: Aa3M54qEIIwjbICBockgF-EttyKCwbXtTk9HS19ZXqNxnRg1zpomsnqLXBz3XTs
Message-ID: <CA+=0d2ZDg9fh2SqpsWvc4aHcrHuDVpWw-2w3t2=WwZsfyWrM=g@mail.gmail.com>
Subject: Re: [PATCH 1/5] scsi: ufs: core: Cancel flush recheck in PM error recovery
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 2026-12-17 at 17:04 +0800, sashiko-bot@kernel.org wrote:
> - [Medium] scsi: ufs: lockless pm_runtime_status_suspended() race in PM
>   recovery

On v7.3+, patch 5 disables W-LUN runtime PM during EH so this window is
closed. On v5.10..v7.2 it's a very small window and a failed concurrent
resume sets runtime_error on the W-LUN anyway. Still, moving the cleanup
behind pm_runtime_set_active() succeeding is easy to do if we spin a v2.
