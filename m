Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76B2606A684
	for <linuxppc-dev@archiver.kernel.org>; Sat,  2 Jan 2027 12:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Xcsgeh+9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k1g176cK6z2y2X;
	Sat, 02 Jan 2027 23:27:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1033"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798892843;
	cv=none; b=VMgSQnub77Yz+bSfePloUd3yZkz/4EOlVt70JvuHJw9QburrrSmhhaD5Rn6J8vihyYx4oH14HHNfRVZlRhzrpgrU5UWiq8v04cnu7Sr+YPVRb8fx57seNNec9++alFThx/dyLYaN7ToYGMcysVo7UA+AYSUKdxDF5avspJx+Zv7gkgRqQqd9EtuK/xj8S1r63z2Cm/rUP2vdeBhjuZQwP5+WR6EhWtZAe0BFVDOxURoAig7Bx56Ux9WjbzBEzFyb2YikNXOg2P0H3UKblc+W1qW4ufWO5GKRX+0Qx0LaP++sgUHeRMJifuFa/uj4AU7Pgt6CC6WVH4tddwmdLpHHVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798892843; c=relaxed/relaxed;
	bh=YNmpgJK+KvbKDgLuw6qHmNqhVQzhqa5F/PVVmk216Dk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=DWSHXYN7whWskyhnAnMg2eNMvGkd1p0WfIGY3wEPXDjkUmrXzQBgYmZhoIh3VEserkKyYt0QCSv6pWoxLacLiohkfbXm0ehqFb/LGCUV6T0NHCfEYDAxPTacAaiqfJH5ug3sl6Za/Zi0J68siZvUv1yxSny6fmHm6smgWoDlOvfHS4YR0MhrEaZkeKMShHMFjPfIQE5axXmY7pMymEkAffZZQa6mrPXAXokGHIpi35Kts4vt9fvbC/IjlY1eVGbhjexqVzZsHJ4QHZ73xPplX48MscoY1yqvE8bQwbLuIHOziEM2PcfHaJeLuH2aN+KfdkD2Hpr4uhCz0Tlk2B14WQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Xcsgeh+9; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::1033; helo=mail-pj1-x1033.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Xcsgeh+9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::1033; helo=mail-pj1-x1033.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1033.google.com (mail-pj1-x1033.google.com [IPv6:2607:f8b0:4864:20::1033])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k1g155WCbz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 02 Jan 2027 23:27:21 +1100 (AEDT)
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3bc6a363646so2502621a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 02 Jan 2027 04:27:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798892838; x=1799497638; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YNmpgJK+KvbKDgLuw6qHmNqhVQzhqa5F/PVVmk216Dk=;
        b=Xcsgeh+9YzwPCuIO9+xE1S1uFh/csOo5bBoH37i7gsECEmiEmrmpBYIHC8jfNmFzxY
         6gCDs1AJwv4JORdIxiAb7dzWut75gXoWs3iP7i6yODfmoSSQA30JDCev+G/r/WjHo+UY
         f2B+w2UZ+VG2WsustmUb6btfXH30EwzcH/L4e7igqGFebr5bqfiJj9kyxhnMMus8Yz4l
         XOUp6vwRyFXS2krT7L0+avv4ztulSLUhBn3eLr7SWJXuGCaLXBiVefufdQtTUroyNYp+
         pLA7k42CNa8IV0HbU9zmhM3nEULhC/ha+/VRvC2rMOKAEJsM+dkMv5X0MipaOBq13zqt
         pfOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892838; x=1799497638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YNmpgJK+KvbKDgLuw6qHmNqhVQzhqa5F/PVVmk216Dk=;
        b=ohaYSzQxQaca5yxmeDvUq9JAw3kwLvhseqqRgfCw8V5QGq2PGYwfa+FisgAYfzx4UP
         PPB8S4hG2qAaGfIX8YeREFfof0ov6Ya6Vy3Yf7P28MYYYmLJ4Y6XRtBKoWtYSSMak3xD
         0RVvj8cd+jARui1CDZtGg89PtwACQ8LjLVswdd7goJtlu47+ScZQAEiRXVX0SiOVn9S7
         WEr8TYmnH0YgL5PeBkEP+rYivT3WpEfbSOWWv69SxNyVub38aUUHHpHUzschaK6qdWht
         H+cAW+JpLdIsCO/Hg/1Jz812TtataWkUIF5p/DbyvINxuQPE167KWzRYiHkj5rpKcCOb
         miRw==
X-Forwarded-Encrypted: i=1; AL+hErFAqSIVUfHElzbSKk5i5OXtgQ+NemlbGjtyacQ55W3MtBkadsu841kgfrStwLEpkbc4D+7923XODb7P6Kw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGtgSNL8IK3Ml0XxZw5hhpiIu80Jo/8uQ0R1/Wuv278GyOT+q0F
	EC14hzIlfj1FgkxNdZWpyYWm8bqTDJZmuuJFoGFKZLL+LlHHH5a5FBbp0CLGmOZ5dI0=
X-Gm-Gg: AZFdTZccGqdmZCo8OEhYFQ7d8INq0NjgVLt/bfGlKgxeLY341FKYghwN0nK4qnl3/au
	DMhzr2DR+PUl8Ev4LODD0EHK/zRA4fW9Zlcp1wl3voJntimaM0BGp4E6IghjQs26PClsKTSKY/i
	m+g6dYQZBhvK47Vkd2VJj1kiDdKmkLkii8NreCSVAO51oednVh8eCRk3LSVaFWmwr0taxe281tT
	zlIOBLeHGPyk/2el69IB8CUuGCwCMi9NOYKj5QofY/Udn06mVMyC0iIjQWAPbpfmU37sUM1cL/0
	b5VbGd/COisIe0h6FtW+2nzYvbEyYexCfNZ1a2FZ7S/fVwA2KW3nhnKB0qy3ftdvauov6OTlzSE
	hX73rJ0/G4HrrrG3oIEjVeE+CZLXoEohWTL573uPmDPsES//ozHKUdhVFbidpNmeMI/w1RiX8sX
	uhueoYGhUGg44dsvOJHYDeOUgzE3Y7Wu8GudibQMYqnLGJWWYyWMhxFd9hnANmG6dN30YBO7dLO
	/uYM6PTBozyMzu29k0yN5Zsjkpe6pmiqbGeVaP389HvBJeNC66mFsCY1xmwA6zDlItetaBiHpyU
	G036VYdBnWXm1Wf+xXFYUtoqBRuMdSbwaR+avFCHEB6YPV3Dp/knLkyuSLuHzay51MB06pfTnAO
	zNvL6815lYivkeAUL0Gp2/9kpKWL4169UoPCTtgF1+Ok6PEGD6eRCG28cGbYzkG2X6Qz+UNFOL4
	tAQfs6mpxpoErGnCA=
X-Received: by 2002:a17:90b:1a8b:b0:3b9:bf5e:470 with SMTP id 98e67ed59e1d1-3bbbb48d10fmr25651731a91.27.1798892837770;
        Sat, 02 Jan 2027 04:27:17 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-8cc0-4416-d79e-6cd1.sta.dodo.net.au. [2403:4800:34cf:9200:8cc0:4416:d79e:6cd1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm38457580a91.2.2027.01.02.04.27.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 04:27:17 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	Alex Deucher <alexander.deucher@amd.com>,
	dri-devel@lists.freedesktop.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: Re: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV before SMU 13
Date: Sat,  2 Jan 2027 23:27:09 +1100
Message-ID: <20270102122709.36296-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217052602.85177-1-8@tle.id.au>
References: <20261217052602.85177-1-8@tle.id.au>
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christian,

To close this thread: the problem is in the firmware of the machine, and
a firmware update makes it go away. Nothing needs to change in the
driver, and the prototype I posted on 17 December should be forgotten
along with the patch.

The machine is a Raptor Blackbird (POWER9, OPAL). It was on Raptor's
firmware release 2.00. With that release a restart does not reset the
PCIe slot: after a reboot with amdgpu bound, the card still has the
command register and the BARs that the previous kernel gave it, and the
MODE1 reset on init fails as in the logs earlier in this thread.

I went back to 2.00 and then to Raptor's 2.10 to check, with the same
card (RX 6600 XT), amdgpu bound at shutdown each time and no workaround
in user space:

- 2.00, with the prototype loaded: the card arrives as the previous
  kernel left it ("enabling device (0544 -> 0546)"), and the prototype
  then resets it through the bridge. I did not run the unmodified
  driver on 2.00 again; its failure there is what I reported in
  December.

- 2.10, with the unmodified driver: the card arrives reset ("enabling
  device (0140 -> 0142)"), the driver does no reset on init, and the
  card is posted as after a power-on. Two restarts of two.

- A firmware built from newer components than 2.10, with the unmodified
  driver: the same, three of three.

I have not found out which change between the two releases it is.

So this was never the driver's to fix, and I am sorry for the noise. For
anyone who finds this thread with the same symptom on an OpenPOWER
machine: update the firmware first.

Thanks for the review, which is what made me look further.

Trung

