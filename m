Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22A5606A322
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 01:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sU5YBYry
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh9d60CZdz2yDs;
	Sat, 05 Dec 2026 12:24:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796433865;
	cv=none; b=aew2MGH/b+8iUw5RJUZ6NVlMKbcoCh6ZJt0FLMJZRvpwSK/Qjxv6eZ7TsOvZFSai3UD2O5evWFgES3ZAIvbFTL/jes7DktQ+zsgJayt/aaDH/UrqTORTUrmm4TsDhA99wz/caPy0m9fMyOZxh6o1SE2D8Gqcs4H+16Pao0KUcXPZAaxnijM2IC47VSXz8ifzwu25XTvltLhRsJb6cS2OyXRkHDVMJS9iB8hPQKum9LlKw/s3AvQPvMpXCQ7VraZx4K+W0Q+W6RqaoSuQS9G144nGrbGwaqipDR1h8FhmqBrmxk/qXOyweICAHZZussMkZf7C24caDPgHlF3k/qz9nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796433865; c=relaxed/relaxed;
	bh=WLC6+GNwWQFh0cEeAAMCSOHz9bvXhiCDfphYp42yVmw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=UquG0gfRqOPz20p6QzvYM3cW2vKeDhKX3g8/UjynGCmsGTgIVdRKoydBMd/OUY6zIpeZCtl3IhL70Z9uqVg2cSrrjON8u7a11tPff30UwO+96P/6FRTSTQGu9vizul4kkPShvJ5t5WG1jIht7h1u8+VF2wrKekQ2do/YBMADMTcwb1eRPLEp6RNC2uUtUPBKNC0/mjD7gH20PUuA4rzDIsmZQ45UNVhOQjlq6wGTWp7OpkrZUKGdiUjmCWbaroB3G1PPW5wdJEcxRIGtVsLqzvYON0rlGboz1VNhyjBC8YuuQp5y+nfM5JQwKTWSRuhVlVLEBypFrHW8t3X3lGa3sQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sU5YBYry; dkim-atps=neutral; spf=pass (client-ip=115.124.30.101; helo=out30-101.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sU5YBYry;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.101; helo=out30-101.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jh9d35pK6z2xwP
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 12:24:21 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796433852; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=WLC6+GNwWQFh0cEeAAMCSOHz9bvXhiCDfphYp42yVmw=;
	b=sU5YBYry8ShDj7itQPd/SJS8bgonMCAgZTsL8mRSY8oBbtTtcYxI7U4F3nhv7GYr8smylywpJN6LoJEd+vk9uZtz2US6eabsARZbaAJVQR6pgsV3x91AnXhhPYZQZYH+GM2zjU6fi1o56yF5SDHKc3iBLUSczH9+bns5zzRZW1Y=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=73;SR=0;TI=SMTPD_---0XGIK4hI_1796433838;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGIK4hI_1796433838 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 09:24:09 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: tongweilin@linux.alibaba.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	akpm@linux-foundation.org,
	rafael@kernel.org,
	mark.rutland@arm.com,
	james.morse@arm.com,
	robin.murphy@arm.com,
	nikumbh.adi@gmail.com,
	tony.luck@intel.com,
	guohanjun@huawei.com,
	mchehab@kernel.org,
	lenb@kernel.org,
	xueshuai@linux.alibaba.com,
	tongtiangen@huawei.com,
	tianruidong@linux.alibaba.com,
	baolin.wang@linux.alibaba.com,
	ashok.raj@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	ljs@kernel.org,
	surenb@google.com,
	shivankg@amd.com,
	wangkefeng.wang@huawei.com,
	xiangzao@linux.alibaba.com,
	ying.huang@linux.alibaba.com,
	linmiaohe@huawei.com,
	nao.horiguchi@gmail.com,
	ziy@nvidia.com,
	tujinjiang@huawei.com,
	mgorman@techsingularity.net,
	kaitao.cheng@linux.dev,
	chengkaitao@kylinos.cn,
	muchun.song@linux.dev,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	kees@kernel.org,
	andreyknvl@gmail.com,
	dvyukov@google.com,
	glider@google.com,
	ryabinin.a.a@gmail.com,
	vincenzo.frascino@arm.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	aneesh.kumar@kernel.org,
	naveen.n.rao@linux.ibm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-acpi@vger.kernel.org,
	linux-mm@kvack.org,
	linux-hardening@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linuxppc-dev@lists.ozlabs.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH v3] mm/highmem: refuse to copy hwpoisoned folios in the !copy_mc fallbacks
Date: Sat,  5 Dec 2026 09:23:55 +0800
Message-ID: <20261205012355.1405976-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261111111033.627610-1-tongweilin@linux.alibaba.com>
References: <20261111111033.627610-1-tongweilin@linux.alibaba.com>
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Weilin, all,

On Wed, 11 Nov 2026, Weilin Tong wrote:
> I will be taking over the development and upstreaming of the arm64
> ARCH_HAS_COPY_MC series, building on Tiangen's and Ruidong's work.
>
> This work is already underway. I will follow up on the feedback
> from previous revisions and plan to submit an updated series
> in the near future.

Thank you, Weilin, for agreeing to this handoff. I also thank Tiangen and
Ruidong for the earlier work. I have prepared the next version locally.

It starts from Ruidong's v15:

  https://lore.kernel.org/all/20260618092124.3901230-1-tianruidong@linux.alibaba.com/

The target is upstream v7.4-rc5. The new version addresses the outstanding
caller audit, GHES context/queue handling, MOPS/MTE and poison queue/offline
feedback. The cover letter links the prior versions and review history,
documents the changes, and distinguishes completed validation from work
that remains untested. Original authorship and existing review tags whose
conditions still hold are preserved; substantial rewrites require fresh
review.

Adi's non-APEI proposal remains explicitly outside this version's scope:

  https://lore.kernel.org/all/20261028045028.72644-1-nikumbh.adi@gmail.com/

I have also raised an interaction with Shivank's batch-copy series. The
proposal is to separate raw-range batching from ARCH_HAS_COPY_MC through
an explicit architecture opt-in, without importing the batch series into
this arm64 version:

  https://lore.kernel.org/all/20261204034522.302814-1-jiangtianfeng@linux.alibaba.com/

Best regards,
Jiangtian

