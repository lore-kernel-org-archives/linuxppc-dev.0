Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAAA606A33E
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 17:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omSlc9ml
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgysn3VTwz2xL4;
	Sat, 05 Dec 2026 04:19:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796404781;
	cv=none; b=SAAvKvzaa6a9p11RI0+Lovsa3aAAsNSJmx8TGs4dje5X5UqGg5vhlXIFGOhtLXXvGoHyhLyeXxXXlysb533y96UGFlS8RqjZXkmWIUmERS02Jx4+C7O9u5EVea6fp+FWQt8dHm0X2w09xz/r2W7fGiIWjfTz66PgwYLtHmHaVXWDORBGwNskfWPaZp7VK1+40WQkgjFkkZ/7Je1cS8yi9ockv2E+jQ+Z1JF6jD7IjS2Idr0xbCQEvfKXzqq3mKVGV4hOY05j5aZzPo1QxC8HSzyWlTv4VR2Fwf6r4X/HX0WgCb9oUUQ5vWffQ3LOFsyndjjIwnZMn1jIdWULUngZYg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796404781; c=relaxed/relaxed;
	bh=1xt3UcuxVCfRCgpzvigzDBbmXQVRVuacpAnnwtgVBf4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=fIXBJ0/3q3gRYrnDCSV/Qr8Pc7w8ZFXGkyxjEoRd+lU7E0WLQl64XlBmO3/KzGqrGenAtXxZMc0geXtnQXBMMs385HNtEG/St2osH61WlASNvsgQfNKmA6NGeQSOtPVw7zMDZAWqALH+LbTJ6vMJsTW9XnG9Z0KPEmDG22ekKvvZQycUn6DQzRkzA3HHmZxyQN8lUcmSWywOive3MflG2WdcZRXALEL4HkQZGwNL940CJj6QUPw/sBK6ciyD599J8RUVbgWm8kILQwZBrCyGAxwysKsaHdEoRaBDX753pVAfHkw5Ko9C+HiZmXN/IawdKuyEjGdKNJbsuOih3EcqWg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omSlc9ml; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=namhyung@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omSlc9ml;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=namhyung@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgysm5p1hz2y2f
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 04:19:40 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ED9A64019A;
	Fri,  4 Dec 2026 17:19:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BC481F00A13;
	Fri,  4 Dec 2026 17:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404777;
	bh=1xt3UcuxVCfRCgpzvigzDBbmXQVRVuacpAnnwtgVBf4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=omSlc9ml4naokaov/jsuuJf0uAulGQoDIvzjxiyORrBRd2PZJwfNUi4Bcd3uPAr19
	 Gh5OsNOOpleTKqVzlernkob7Qmj6UCphCvZAWK8BiFIEirHeiWMFYfZfOkM4V2L/ga
	 3qwXYsweW7tclw4l+JhX0uktIv0YQmVhXnbVIA1ir6Ug+nu+eX+1bEYYvZP8xU0sOs
	 mZMWE4NEOmN4NqKdkunXeyCQvw+dX8xy/8Fs/FwcxRfjiAmX+rDKM3grusPAd320bR
	 5BpJls80YG/vL4sqNVbITGKhKJ5bk5wJIzrz6rR3o2FkUM2eRyzwqM55maKL6IuQTM
	 g3+JxMopa7j/A==
From: Namhyung Kim <namhyung@kernel.org>
To: acme@kernel.org, jolsa@kernel.org, adrian.hunter@intel.com, 
 james.clark@linaro.org, tmricht@linux.ibm.com, maddy@linux.ibm.com, 
 irogers@google.com, bradley.morgan@linux.dev, 
 Athira Rajeev <atrajeev@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 hbathini@linux.vnet.ibm.com, tejas05@linux.ibm.com, tshah@linux.ibm.com, 
 sashiko-bot@kernel.org
In-Reply-To: <20261202172048.99786-1-atrajeev@linux.ibm.com>
References: <20261202172048.99786-1-atrajeev@linux.ibm.com>
Subject: Re: [PATCH V3 1/2] perf disasm powerpc: Don't use a string literal
 as the instruction name
Message-Id: <179640477695.2874206.4277511575293037058.b4-ty@b4>
Date: Fri, 04 Dec 2026 09:19:36 -0800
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 22:50:47 +0530, Athira Rajeev wrote:
> When the disassembler isn't used, disasm_line__parse_powerpc() sets the
> instruction name to the string literal "".  That name is owned by the
> disasm_line: disasm_line__free() does zfree(&dl->ins.name), and
> check_ppc_insn() replaces it with a strdup()ed name when the raw
> instruction is a memory or arithmetic one.
> 
> For instructions that check_ppc_insn() doesn't name, the literal is
> passed to free(), which makes glibc abort with "free(): invalid
> pointer".
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung



