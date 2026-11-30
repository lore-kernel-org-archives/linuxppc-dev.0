Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CAD606A31C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 07:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Z2ES6Y+D
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdG3c5xqNz2xlP;
	Mon, 30 Nov 2026 18:33:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796010129;
	cv=none; b=gg3m9it4taTmhBtCvtVUHHOCPANI0WtE4+g1bVYaf+QDr+psZ0bmUNDeuAA1cxFJDV5LsjA66wuszY6rC7beA0gIDIYpb0/oqYewcb3akBcJ0jrQdF6NTVWzzOfMPUKpCkMQYKCY0kdcbcL8K2e6tq0isXgvel2Qkdl+r1K+bog7AVcFKMtaMj6DAOOrk1ykt3fuaKCycr3BGfDF0kkHq1ZBnLxNJ2N1FdEsanfrYE0ytUZTVjDWaUJo4OfncL1bsPjo8SMPaIGHWesWADqQ7DQksZXfqyuJKHaM3roCxbic5pYs3UZss9enc73XgdoPr0f1TYLFNY5sOWDw2d5Dxg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796010129; c=relaxed/relaxed;
	bh=s6otI8ahxr6fWLXM1cQjry9o38GSpsR133CcK0SNa2Q=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=m1hj3CvmU9sr/HKOO/YJUdYhMhYZEzaSX0b406pGU0VYy56F/kwaltBRjmTYmac9A+jaK62C79RF23hjOnilUWWOlu9rPqHQgqn08tg2za8SJ1QhwnU8nb+2JmVwBChszcxhUh2BtuGYfNFbB1KDZ0LOetk5EYf1jExmBEF+vD99fva3RNtKH/K4OSvPqcD8p94zAn2SpGdO3pmc3xgKKVCWIrhSJ8obIVSStPT3cPpRZOfFIipAjlN8VsRp87UHl4sNq+8NBSRoKAuxGy8633sdItEcRpoFOHVkYMH6cFqxu5+wZnI1SQEKE1xZhOWmyzYahLkl3kgNjWYQCn8nYQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Z2ES6Y+D; dkim-atps=neutral; spf=pass (client-ip=115.124.30.132; helo=out30-132.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Z2ES6Y+D;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.132; helo=out30-132.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jd8wG6BVhz2xdb
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 14:42:05 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796010120; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=s6otI8ahxr6fWLXM1cQjry9o38GSpsR133CcK0SNa2Q=;
	b=Z2ES6Y+D/gpAOydTUb3pzny+PjgutQAlasPO38LpiqSNpR7PZuIUj2Hk4LwpIYQeNTc3uoQxL9OdQDjefM2Q2Sw0M3nNYDFj7RkVkwgJqhyWSy1OwbKBTQxNoOQAbO4k3iy3iPkjyAHuz46YessuXFCxiyyMoR4Xxs+Kgwxz2P8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=30;SR=0;TI=SMTPD_---0XFeJH9z_1796010108;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XFeJH9z_1796010108 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 11:41:57 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: tianruidong@linux.alibaba.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	rafael@kernel.org,
	tony.luck@intel.com,
	guohanjun@huawei.com,
	mchehab@kernel.org,
	xueshuai@linux.alibaba.com,
	tongtiangen@huawei.com,
	james.morse@arm.com,
	robin.murphy@arm.com,
	andreyknvl@gmail.com,
	dvyukov@google.com,
	vincenzo.frascino@arm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ryabinin.a.a@gmail.com,
	glider@google.com,
	christophe.leroy@csgroup.eu,
	aneesh.kumar@kernel.org,
	naveen.n.rao@linux.ibm.com,
	tglx@linutronix.de,
	mingo@redhat.com,
	ashok.raj@oss.qualcomm.com,
	nikumbh.adi@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com
Subject: Re: [PATCH v15 0/8] arm64: add ARCH_HAS_COPY_MC support
Date: Mon, 30 Nov 2026 11:41:45 +0800
Message-ID: <20261130034145.3949645-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260618092124.3901230-1-tianruidong@linux.alibaba.com>
References: <20260618092124.3901230-1-tianruidong@linux.alibaba.com>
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ruidong,

On Thu, 18 Jun 2026, Ruidong Tian wrote:
> This series continues Tong Tiangen's work on arm64 ARCH_HAS_COPY_MC
> support. We encounter the same problem, and from a forward-looking
> perspective, large-memory ARM machines will suffer more from this class
> of issues, which motivates us to push this feature upstream.

Are you still planning to respin this series?

I would like to help move it forward. Ashok's July 2 comments appear to
need addressing in the next version:

- Patch 5/9: satisfy the tree-wide caller audit condition attached to
  Ashok's Reviewed-by for the highpage return value change.
- Patch 6/9: address the ACPI_APEI_SEA Kconfig dependency, MOPS
  documentation, build and fixup issues, MTE failure state, and poison
  queue/offline ordering.

There is also Adi's non-APEI copy_mc_to_kernel() patch:

  https://lore.kernel.org/all/20261028045028.72644-1-nikumbh.adi@gmail.com/

It conflicts with v15, but Adi has offered to rework it on top of your
series. So far it appears to have only automated review, not maintainer
acceptance. Would the maintainers prefer non-APEI recovery to remain a
separate follow-up, or should its requirements be considered in the next
version of this series?

If you are already preparing v16, I can help with review, the caller
audit, and build/KUnit coverage. If not, would you be open to me assisting
with a respin? Any such respin should preserve the original authorship and
existing tags whose conditions still hold, while major rewrites should
receive fresh review. The per-version changes and review history should be
documented in the cover letter.

Best regards,
Jiangtian

