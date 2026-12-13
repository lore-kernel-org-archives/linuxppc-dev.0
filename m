Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FCA606A6A6
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiNuzVEj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnPCX31LVz30Qv;
	Mon, 14 Dec 2026 00:23:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797168232;
	cv=none; b=c/gKQH+haOpRNXJWlkLfjAAJN/uWOdQ7WreD9k7rb17cSeVlg3FAVc7xEBSaxp6zQ2Una44KpOSEeO6eixUsPYBl7sN8z0l7lJsGEfVkunwPWw6B/egjfddMLAnPEZUf3CRo/huaUwn9fTwn8DtI/goXmI06XgBU9ZajKDt7D0XGXj85fhmm+rM4bdZGOOFrfD6MDU1j5WTs9EiPLlFLSp+ruYVQ3gRVFb8DbijkNyAy5b++OfIurnSnOwwUfsAMYbPJ1IKjpRcVbZOifa2s9d7CyQX69A+zRDyMXcvA25/Fvm6DOJC8cxbvw7TWSih53cL92HmrGq9q7dXfYczspw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797168232; c=relaxed/relaxed;
	bh=+qpvaUbU7LbuzCZNBEvVrgTV1EsZ1C+4I6u26mi0kHc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Bms1aHoh/lzCrBgLO2YRhs3eI8SHchcaN4ykfbFOnLmpKoet8MFop00F7Yxl3yvvPQi1tH/y3PshyrrMUrVRFoeF48ZMR0ftZn6SH1KGftJw0P4290x6rm+Xt99C/cP3NspE1UHxF3Rb/R0Rpx+ZO7wt9HdNnl7Ydy3FwyjgypCU/HQv2/zYTztvg6ZQYpT7yiFJU71fMiTCnt+axo4VcD2TphzgC2jf09DI1PKbVCAvtTyu4KQRbVliPyXMl/4/DkKN1ZzQ+VabGWBKzTr5DaeZa3JJ5lxQ1IqYVYJT9IZ4GfZr1zTL2oIOXbyVjsIu7fv0v4Jn9aBggVgMRap7BQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiNuzVEj; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=will@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiNuzVEj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=will@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnPCW3wTmz30CZ
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 00:23:51 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A845844F8D;
	Sun, 13 Dec 2026 13:23:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C780B1F00936;
	Sun, 13 Dec 2026 13:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168228;
	bh=+qpvaUbU7LbuzCZNBEvVrgTV1EsZ1C+4I6u26mi0kHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FiNuzVEj3zwIbjjg949r1CyN0Oct4Fzel234TSCpyHNrcgJPxINCBw3boMdL77Oas
	 TnbluMFwtmT1HsLpjF3q9qVsyTUJLuo7EObITBV50+ZswXwpuyJ/O/LHEzrCdCHR7H
	 fL3xDTsT5OA+GpcBAB/5ts4ZbKl0h2a0IuZcc/hfIScfkdCfvV25B1fJOTN5MHXE4P
	 uub1vmi/MLr/ABSu6TCoeidfCE9mJy+K4r3pN0v8CplhHlgIMplCM/kVK55hL3NLwN
	 xmQr5vfV/u1ACzEnD/CoxsnnMmt1GG5mpgijh6BYuKtwLd4rOrMT2JtKaXzcO0UDxB
	 D9tElq6DikSVw==
From: Will Deacon <will@kernel.org>
To: Shuah Khan <shuah@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Darren Hart <dvhart@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	=?UTF-8?q?Andr=C3=A9=20Almeida?= <andrealmeid@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	"David S. Miller" <davem@davemloft.net>,
	Andreas Larsson <andreas@gaisler.com>,
	sparclinux@vger.kernel.org,
	Mark Brown <broonie@kernel.org>,
	=?UTF-8?q?Ricardo=20B=2E=20Marli=C3=A8re?= <rbm@suse.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/7] selftests: report per-suite build results without failing the build
Date: Sun, 13 Dec 2026 13:22:48 +0000
Message-ID: <179710071553.2790638.16874321939438298354.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261014200115.1363363-1-sashal@kernel.org>
References: <20261014200115.1363363-1-sashal@kernel.org>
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 14 Oct 2026 16:01:08 -0400, Sasha Levin wrote:
> Building the selftests succeeds as long as one target builds, so that a
> single broken suite does not cost CI systems the coverage of all the
> others. Commit cad6f32665cb ("selftests: Deescalate error reporting")
> restored that policy after commit 7e47389142b8 ("selftests: Preserve
> subtarget failures in all/install") had made any failure fatal. The
> other side of the policy is that make cannot say which suites failed,
> and CI systems fall back to guessing from the installed files, which
> misses suites that installed their scripts but failed to compile and
> flags suites that legitimately install nothing.
> 
> [...]

Applied the arm64 Makefile fix to arm64 (for-next/selftests), thanks!

[4/7] kselftest/arm64: keep building and installing after a subdirectory fails
      https://git.kernel.org/arm64/c/e2f9b1b9efc2

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

